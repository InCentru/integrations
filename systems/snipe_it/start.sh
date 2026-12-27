#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Snipe-IT with a MariaDB database, an administrator (example-admin) and its API key, an asset
# category, the model "Example Laptop 14", the assets EX-0001 and EX-0002 (bought 2024-01-01 with a
# 12-month warranty and an audit due since 2020-01-01), the consumable "Example Toner" with fewer left than
# its minimum, the licence "Example Office" that expires on 2030-06-30, and the location "Example Room".
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-snipe-it
db=$name-db
network=$name
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" "$db" >/dev/null 2>&1 || true
docker network rm "$network" >/dev/null 2>&1 || true
docker network create "${labels[@]}" "$network" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$db" "${labels[@]}" --network "$network" \
  -e MARIADB_RANDOM_ROOT_PASSWORD=1 -e MARIADB_DATABASE=snipeit -e MARIADB_USER=snipeit \
  -e MARIADB_PASSWORD="$db_password" mariadb:11.4 >/dev/null
if ! wait_for 120 MariaDB docker exec "$db" healthcheck.sh --connect --innodb_initialized; then
  docker logs --tail 50 "$db" >&2
  exit 1
fi

# The container migrates the database when it starts, so it starts once MariaDB answers.
url="http://127.0.0.1:$port"
app_key=base64:$(python3 -c 'import base64, secrets; print(base64.b64encode(secrets.token_bytes(32)).decode())')
docker run -d --name "$name" "${labels[@]}" --network "$network" -p "127.0.0.1:$port:80" \
  -e APP_KEY="$app_key" -e APP_URL="$url" -e APP_ENV=production -e DB_CONNECTION=mysql -e DB_HOST="$db" \
  -e DB_DATABASE=snipeit -e DB_USERNAME=snipeit -e DB_PASSWORD="$db_password" \
  "$image" >/dev/null
if ! wait_for 300 Snipe-IT curl -fsS "$url/login"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

artisan() {
  docker exec -u docker -w /var/www/html "$name" php artisan "$@"
}
password=$(random_password)
artisan passport:keys --no-interaction >/dev/null
artisan passport:client --personal --name=incentru-test --provider=users --no-interaction >/dev/null
artisan snipeit:create-admin --first_name=Example --last_name=Admin --email=admin@example.org \
  --username=example-admin --password="$password" >/dev/null
# Snipe-IT sends every request to its setup page until a settings row exists, so make the one the
# setup page would. The PHP code is in single quotes on purpose.
# shellcheck disable=SC2016
artisan tinker --execute '$s = new App\Models\Setting; $s->site_name = "Example Org";
  $s->alert_email = "admin@example.org"; $s->alerts_enabled = 0; $s->pwd_secure_min = 10; $s->brand = 1;
  $s->locale = "en-US"; $s->default_currency = "USD"; $s->created_by = 1; $s->email_domain = "example.org";
  $s->email_format = "filastname"; $s->next_auto_tag_base = 1; $s->auto_increment_assets = 0;
  $s->zerofill_count = 0; $s->saveOrFail();' >/dev/null
token=$(artisan snipeit:make-api-key --user_id=1 --name=incentru-test --key-only | tail -n 1)

api() {
  curl -fsS -H "Authorization: Bearer $token" -H 'Accept: application/json' -H 'Content-Type: application/json' \
    -X POST -d "$2" "$url/api/v1$1" | python3 -c '
import json, sys
body = json.load(sys.stdin)
if body.get("status") != "success":
    sys.exit("Snipe-IT refused the request: " + json.dumps(body.get("messages")))
print(body["payload"]["id"])'
}
# The database migrations create the status label "Ready to Deploy".
status=$(curl -fsS -H "Authorization: Bearer $token" -H 'Accept: application/json' "$url/api/v1/statuslabels?search=Deploy" |
  python3 -c 'import json, sys; print(next(r["id"] for r in json.load(sys.stdin)["rows"] if r["name"] == "Ready to Deploy"))')
category=$(api /categories '{"name": "Laptops", "category_type": "asset"}')
model=$(api /models "{\"name\": \"Example Laptop 14\", \"category_id\": $category}")
api /hardware "{\"asset_tag\": \"EX-0001\", \"status_id\": $status, \"model_id\": $model, \"serial\": \"C02XK1EXAMPLE\"}" >/dev/null
api /hardware "{\"asset_tag\": \"EX-0002\", \"status_id\": $status, \"model_id\": $model, \"serial\": \"C02XK2EXAMPLE\",
  \"purchase_date\": \"2024-01-01\", \"warranty_months\": 12, \"next_audit_date\": \"2020-01-01\"}" >/dev/null
supplies=$(api /categories '{"name": "Supplies", "category_type": "consumable"}')
api /consumables "{\"name\": \"Example Toner\", \"category_id\": $supplies, \"qty\": 2, \"min_amt\": 5}" >/dev/null
software=$(api /categories '{"name": "Software", "category_type": "license"}')
api /licenses "{\"name\": \"Example Office\", \"seats\": 5, \"category_id\": $software, \"serial\": \"EXAMPLE-KEY-0000\",
  \"expiration_date\": \"2030-06-30\"}" >/dev/null
location=$(api /locations '{"name": "Example Room"}')

printf 'SNIPEIT_URL=%s\nSNIPEIT_TOKEN=%s\nSNIPEIT_ASSET_TAG=EX-0001\nSNIPEIT_MODEL_ID=%s\nSNIPEIT_STATUS_ID=%s\nSNIPEIT_LOCATION_ID=%s\n' \
  "$url" "$token" "$model" "$status" "$location" > "$env_out"
