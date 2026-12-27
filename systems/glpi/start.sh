#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts GLPI with a MariaDB database, turns on its API, and makes an API token for the built-in
# administrator (glpi), one for the built-in technician (tech), and an app token. The sample data:
# the group "Example Helpdesk", the people ann.example (who has the computer EX-0001, a monitor and a
# phone), ben.sample and cleo.sample (technicians), the computers EX-0001 (warranty ended) and
# EX-0002 (nobody has it, warranty ends in three weeks), the licence "Example Office" with every seat
# taken and "Example Draw" with free seats that expires in two weeks, and three tickets: one nobody
# took, one assigned to ben.sample that nobody has touched for 40 days, and one that is solved.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-glpi
db=$name-db
network=$name
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" "$db" >/dev/null 2>&1 || true
docker network rm "$network" >/dev/null 2>&1 || true
docker network create "${labels[@]}" "$network" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$db" "${labels[@]}" --network "$network" \
  -e MARIADB_RANDOM_ROOT_PASSWORD=1 -e MARIADB_DATABASE=glpi -e MARIADB_USER=glpi \
  -e MARIADB_PASSWORD="$db_password" mariadb:11.4 >/dev/null
if ! wait_for 120 MariaDB docker exec "$db" healthcheck.sh --connect --innodb_initialized; then
  docker logs --tail 50 "$db" >&2
  exit 1
fi

url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$network" -p "127.0.0.1:$port:80" \
  -e GLPI_DB_HOST="$db" -e GLPI_DB_PORT=3306 -e GLPI_DB_NAME=glpi -e GLPI_DB_USER=glpi \
  -e GLPI_DB_PASSWORD="$db_password" "$image" >/dev/null
# The container fills the database before it answers.
if ! wait_for 420 GLPI curl -fsS "$url/"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

docker exec "$name" php /var/www/glpi/bin/console config:set enable_api 1 >/dev/null
# GLPI keeps the tokens encrypted, so they are made and read inside the container. The first API client
# takes calls from any address without an app token; the second one has an app token.
tokens=$(docker exec -i -w /var/www/glpi "$name" php <<'PHP'
<?php
require '/var/www/glpi/vendor/autoload.php';
(new Glpi\Kernel\Kernel('production'))->boot();
$key = new GLPIKey();
$client = ['is_active' => 1, 'entities_id' => 0, 'is_recursive' => 1];
$DB->insert('glpi_apiclients', ['name' => 'Example integration'] + $client);
$app = bin2hex(random_bytes(20));
$DB->insert('glpi_apiclients', ['name' => 'Example app', 'app_token' => $key->encrypt($app)] + $client);
echo "app=$app\n";
foreach (['glpi', 'tech'] as $login) {
    $token = bin2hex(random_bytes(20));
    $DB->update('glpi_users', ['api_token' => $key->encrypt($token), 'api_token_date' => date('Y-m-d H:i:s')],
        ['name' => $login]);
    echo "$login=$token\n";
}
PHP
)
token() {
  sed -n "s/^$1=//p" <<<"$tokens"
}
admin_token=$(token glpi)
if [ -z "$admin_token" ]; then
  echo "GLPI made no API token: $tokens" >&2
  exit 1
fi

sample=$(python3 - "$url" "$admin_token" "$(random_password)" <<'PY'
import datetime, json, sys, urllib.request

url, token, password = sys.argv[1:]
session = None


def call(method, path, body=None):
    headers = {"Content-Type": "application/json"}
    headers |= {"Session-Token": session} if session else {"Authorization": "user_token " + token}
    data = json.dumps(body).encode() if body is not None else None
    request = urllib.request.Request(url + "/apirest.php" + path, data, headers, method=method)
    try:
        with urllib.request.urlopen(request) as answer:
            return json.load(answer)
    except urllib.error.HTTPError as error:
        sys.exit(f"GLPI refused {method} {path}: {error.code} {error.read().decode()[:300]}")


def add(kind, **fields):
    return call("POST", "/" + kind, {"input": fields})["id"]


def day(days):
    return (datetime.date.today() + datetime.timedelta(days=days)).isoformat()


session = call("GET", "/initSession")["session_token"]
office = add("Location", name="Example Office")
used = add("State", name="In use", is_visible_computer=1, is_visible_monitor=1, is_visible_phone=1)
stock = add("State", name="In stock", is_visible_computer=1, is_visible_monitor=1, is_visible_phone=1)
maker = add("Manufacturer", name="Example Maker")
model = add("ComputerModel", name="Example Laptop 14")
helpdesk = add("Group", name="Example Helpdesk")


def person(login, first, last, profile):
    return add("User", name=login, firstname=first, realname=last, password=password, password2=password,
               _useremails=[login + "@example.org"], _profiles_id=profile, _entities_id=0, _is_recursive=1)


ann = person("ann.example", "Ann", "Example", 1)
ben = person("ben.sample", "Ben", "Sample", 6)
cleo = person("cleo.sample", "Cleo", "Sample", 6)
add("Group_User", users_id=ben, groups_id=helpdesk)
laptop = add("Computer", name="EX-0001", serial="SN-EXAMPLE-1", otherserial="INV-0001", entities_id=0, users_id=ann, states_id=used,
             locations_id=office, manufacturers_id=maker, computermodels_id=model)
spare = add("Computer", name="EX-0002", serial="SN-EXAMPLE-2", entities_id=0, states_id=stock,
            manufacturers_id=maker, computermodels_id=model)
add("Monitor", name="EX-0101", entities_id=0, users_id=ann, states_id=used)
add("Phone", name="EX-0201", entities_id=0, users_id=ann, states_id=used)
add("Printer", name="EX-0301", entities_id=0)
add("NetworkEquipment", name="EX-0401", entities_id=0)
add("Infocom", itemtype="Computer", items_id=laptop, buy_date="2023-01-15", warranty_date="2023-01-15",
    warranty_duration=24)
add("Infocom", itemtype="Computer", items_id=spare, buy_date=day(-344), warranty_date=day(-344),
    warranty_duration=12)
software = add("Software", name="Example Suite", entities_id=0)
full = add("SoftwareLicense", name="Example Office", softwares_id=software, entities_id=0, number=1, expire=day(400))
add("SoftwareLicense", name="Example Draw", softwares_id=software, entities_id=0, number=5, expire=day(14))
add("Item_SoftwareLicense", softwarelicenses_id=full, itemtype="Computer", items_id=laptop)
new = add("Ticket", name="Screen flickers", content="The screen flickers since this morning.", type=1,
          urgency=3, entities_id=0, _users_id_requester=ann)
old = add("Ticket", name="New keyboard", content="Please order a new keyboard.", type=2, entities_id=0,
          _users_id_requester=ann, _users_id_assign=ben)
done = add("Ticket", name="Password reset", content="I can't sign in.", type=1, entities_id=0,
           _users_id_requester=ann, _users_id_assign=ben)
add("ITILSolution", itemtype="Ticket", items_id=done, content="The password was reset.")
for key, value in {"ANN_ID": ann, "BEN_ID": ben, "CLEO_ID": cleo, "GROUP_ID": helpdesk, "LAPTOP_ID": laptop,
                   "SPARE_ID": spare, "NEW_TICKET": new, "OLD_TICKET": old, "SOLVED_TICKET": done}.items():
    print(f"GLPI_{key}={value}")
PY
)
# Only the database can give a ticket an older date.
old_ticket=$(sed -n 's/^GLPI_OLD_TICKET=//p' <<<"$sample")
docker exec -i "$db" mariadb -u glpi "-p$db_password" glpi <<SQL
UPDATE glpi_tickets SET date = NOW() - INTERVAL 40 DAY, date_creation = NOW() - INTERVAL 40 DAY,
  date_mod = NOW() - INTERVAL 40 DAY WHERE id = $old_ticket;
SQL

{
  printf 'GLPI_URL=%s\nGLPI_USER_TOKEN=%s\nGLPI_TECH_TOKEN=%s\nGLPI_APP_TOKEN=%s\n' \
    "$url" "$admin_token" "$(token tech)" "$(token app)"
  printf '%s\n' "$sample"
} > "$env_out"
