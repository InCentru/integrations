#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts PrestaShop with MariaDB and its demo products and customers, turns its webservice on and
# makes three keys: one for everything the integration does, one that may only read orders, and one
# that may read everything the integration reads and change nothing. It adds the employee
# ben.sample@example.org, the customer ann.example@example.org, a product almost out of stock, an
# order that was paid ten days ago and not shipped, a voucher and an open customer message.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-prestashop
port=$(free_port)

mapfile -t labels < <(label_args)
"$here/stop.sh"
docker network create "${labels[@]}" "$name" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$name-db" "${labels[@]}" --network "$name" -e MARIADB_ROOT_PASSWORD="$db_password" \
  -e MARIADB_DATABASE=prestashop mariadb:11.4 --innodb-flush-log-at-trx-commit=0 --skip-log-bin >/dev/null
wait_for 90 MariaDB docker exec "$name-db" healthcheck.sh --connect --innodb_initialized

url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$name" -p "127.0.0.1:$port:80" \
  -e DB_SERVER="$name-db" -e DB_USER=root -e DB_PASSWD="$db_password" -e DB_NAME=prestashop \
  -e PS_INSTALL_AUTO=1 -e PS_DOMAIN="127.0.0.1:$port" -e PS_FOLDER_ADMIN=admin-dev \
  -e PS_FOLDER_INSTALL=install-dev -e PS_LANGUAGE=en -e PS_COUNTRY=GB -e ADMIN_MAIL=ada.admin@example.org \
  -e ADMIN_PASSWD="$(random_password)-A1" "$image" >/dev/null
# The web server starts only once the shop is installed.
if ! wait_for 600 PrestaShop curl -fsS -o /dev/null "$url/"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

if ! docker exec -i -u www-data "$name" sh -c 'cat > /tmp/sample.php && php -d display_errors=0 /tmp/sample.php' \
  < "$here/sample.php" | grep '^PRESTASHOP_' > "$env_out" || ! grep -q '^PRESTASHOP_DONE=' "$env_out"; then
  echo "PrestaShop did not take the sample data" >&2
  exit 1
fi
sed -i '/^PRESTASHOP_DONE=/d' "$env_out"
printf 'PRESTASHOP_URL=%s\n' "$url" >> "$env_out"
