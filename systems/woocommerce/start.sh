#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts WordPress with MariaDB and WooCommerce, an administrator (example-admin), a Read/Write and a
# Read REST API key, and a small shop: three products (one with sizes), two customers and four
# orders, one of them waiting in processing for five days.
# Usage: start.sh <image> <env-file> <woocommerce-version>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2 version=${3:?the WooCommerce version to install}
name=incentru-test-woocommerce
db=$name-db
network=$name
cli_image=wordpress:cli-3.0.1
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" "$db" >/dev/null 2>&1 || true
docker network rm "$network" >/dev/null 2>&1 || true
docker network create "${labels[@]}" "$network" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$db" "${labels[@]}" --network "$network" \
  -e MARIADB_RANDOM_ROOT_PASSWORD=1 -e MARIADB_DATABASE=wordpress -e MARIADB_USER=wordpress \
  -e MARIADB_PASSWORD="$db_password" mariadb:11.4 >/dev/null
if ! wait_for 120 MariaDB docker exec "$db" healthcheck.sh --connect --innodb_initialized; then
  docker logs --tail 50 "$db" >&2
  exit 1
fi

# WooCommerce accepts API keys in an Authorization header only over https. The container serves plain
# http on 127.0.0.1, so it tells WordPress the request came over https.
url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$network" -p "127.0.0.1:$port:80" \
  -e WORDPRESS_DB_HOST="$db" -e WORDPRESS_DB_USER=wordpress -e WORDPRESS_DB_PASSWORD="$db_password" \
  -e WORDPRESS_DB_NAME=wordpress \
  -e WORDPRESS_CONFIG_EXTRA="define('WP_ENVIRONMENT_TYPE', 'local'); \$_SERVER['HTTPS'] = 'on';" \
  "$image" >/dev/null
if ! wait_for 120 'The WordPress files' docker exec "$name" test -f /var/www/html/wp-config.php; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

wp() {
  docker run --rm "${labels[@]}" --network "$network" --volumes-from "$name" --user 33:33 \
    -e WP_CLI_CACHE_DIR=/tmp/wp-cli-cache -e WORDPRESS_DB_HOST="$db" -e WORDPRESS_DB_USER=wordpress -e WORDPRESS_DB_PASSWORD="$db_password" \
    -e WORDPRESS_DB_NAME=wordpress "$cli_image" wp "$@"
}
admin_password=$(random_password)
wp core install --url="$url" --title='Example Shop' --admin_user=example-admin \
  --admin_password="$admin_password" --admin_email=admin@example.org --skip-email >/dev/null
wp rewrite structure '/%postname%/' >/dev/null
wp plugin install woocommerce --version="$version" --activate >/dev/null
wp option update woocommerce_currency EUR >/dev/null
wp option update woocommerce_notify_low_stock_amount 5 >/dev/null
wp option update woocommerce_coming_soon no >/dev/null
wp option update woocommerce_bacs_settings '{"enabled":"yes"}' --format=json >/dev/null

# Two keys for example-admin, stored the way WooCommerce stores the keys it makes: the consumer key as
# a hash, the secret as it is.
new_key() {
  python3 -c "import secrets; print('$1_' + secrets.token_hex(20))"
}
key=$(new_key ck) secret=$(new_key cs) read_key=$(new_key ck) read_secret=$(new_key cs)
# The values are hex, so they go into the PHP as they are.
wp eval "
  global \$wpdb;
  foreach ([['$key', '$secret', 'read_write'], ['$read_key', '$read_secret', 'read']] as \$k) {
    \$wpdb->insert(\$wpdb->prefix . 'woocommerce_api_keys', [
      'user_id' => 1, 'description' => 'incentru ' . \$k[2], 'permissions' => \$k[2],
      'consumer_key' => wc_api_hash(\$k[0]), 'consumer_secret' => \$k[1],
      'truncated_key' => substr(\$k[0], -7),
    ]);
  }" >/dev/null

if ! wait_for 120 'The WooCommerce REST API' curl -fsS -u "$key:$secret" \
  "$url/wp-json/wc/v3/settings/general/woocommerce_currency"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

# api <method> <path> <json> sends one request to the shop and prints the id of what it made.
api() {
  curl -fsS -u "$key:$secret" -X "$1" -H 'Content-Type: application/json' -d "$3" \
    "$url/wp-json/wc/v3/$2" | jq -r .id
}
mug=$(api POST products '{"name":"Example Mug","type":"simple","regular_price":"12.00","sku":"EX-MUG",
  "manage_stock":true,"stock_quantity":3}')
poster=$(api POST products '{"name":"Example Poster","type":"simple","regular_price":"8.50",
  "sku":"EX-POSTER","manage_stock":true,"stock_quantity":50}')
shirt=$(api POST products '{"name":"Example T-shirt","type":"variable","sku":"EX-SHIRT",
  "attributes":[{"name":"Size","options":["S","M"],"variation":true,"visible":true}]}')
shirt_s=$(api POST "products/$shirt/variations" '{"regular_price":"20.00","sku":"EX-SHIRT-S",
  "manage_stock":true,"stock_quantity":0,"attributes":[{"name":"Size","option":"S"}]}')
api POST "products/$shirt/variations" '{"regular_price":"20.00","sku":"EX-SHIRT-M",
  "manage_stock":true,"stock_quantity":8,"attributes":[{"name":"Size","option":"M"}]}' >/dev/null

address() {
  jq -nc --arg first "$1" --arg last "$2" --arg email "$3" '{first_name: $first, last_name: $last,
    address_1: "1 Example Street", city: "Exampleton", postcode: "1000", country: "NL",
    email: $email, phone: "+31 20 555 0100"}'
}
sam_address=$(address Sam Example sam@example.org)
alex_address=$(address Alex Example alex@example.org)
customer=$(api POST customers "{\"email\":\"sam@example.org\",\"username\":\"sam\",
  \"first_name\":\"Sam\",\"last_name\":\"Example\",\"billing\":$sam_address,\"shipping\":$sam_address}")
alex=$(api POST customers "{\"email\":\"alex@example.org\",\"username\":\"alex\",
  \"first_name\":\"Alex\",\"last_name\":\"Example\",\"billing\":$alex_address,\"shipping\":$alex_address}")

# order <customer> <address> <status> <paid> <line items> makes one order paid by bank transfer.
order() {
  api POST orders "{\"customer_id\":$1,\"billing\":$2,\"shipping\":$2,\"status\":\"$3\",
    \"set_paid\":$4,\"payment_method\":\"bacs\",\"payment_method_title\":\"Direct bank transfer\",
    \"line_items\":$5}"
}
stuck=$(order "$customer" "$sam_address" processing true "[{\"product_id\":$mug,\"quantity\":1},
  {\"product_id\":$poster,\"quantity\":2}]")
order "$alex" "$alex_address" processing true "[{\"product_id\":$poster,\"quantity\":1}]" >/dev/null
order "$customer" "$sam_address" completed true "[{\"product_id\":$shirt,\"variation_id\":$shirt_s,
  \"quantity\":1}]" >/dev/null
order "$alex" "$alex_address" on-hold false "[{\"product_id\":$mug,\"quantity\":1}]" >/dev/null
# REST can't set when an order was placed, so the order waiting in processing is moved back here.
wp eval "\$o = wc_get_order($stuck); \$o->set_date_created(strtotime('-5 days')); \$o->save();" \
  >/dev/null
review=$(api POST products/reviews "{\"product_id\":$mug,\"review\":\"A lovely mug, it keeps tea warm.\",
  \"reviewer\":\"Sam Example\",\"reviewer_email\":\"sam@example.org\",\"rating\":5}")
# Paying for the orders took stock; put the counts back to the ones the scenarios expect.
api PUT "products/$mug" '{"stock_quantity":3}' >/dev/null
api PUT "products/$poster" '{"stock_quantity":50}' >/dev/null
api PUT "products/$shirt/variations/$shirt_s" '{"stock_quantity":0}' >/dev/null

{
  printf 'WOOCOMMERCE_URL=%s\nWOOCOMMERCE_KEY=%s\nWOOCOMMERCE_SECRET=%s\n' "$url" "$key" "$secret"
  printf 'WOOCOMMERCE_READ_KEY=%s\nWOOCOMMERCE_READ_SECRET=%s\n' "$read_key" "$read_secret"
  printf 'WOOCOMMERCE_ORDER=%s\nWOOCOMMERCE_CUSTOMER=%s\nWOOCOMMERCE_MUG=%s\n' "$stuck" "$customer" "$mug"
  printf 'WOOCOMMERCE_POSTER=%s\nWOOCOMMERCE_SHIRT=%s\nWOOCOMMERCE_SHIRT_S=%s\n' "$poster" "$shirt" "$shirt_s"
  # Three days ago: the order moved back five days was placed before it, the others after it.
  printf 'WOOCOMMERCE_THREE_DAYS_AGO=%s\n' "$(date -u -d '-3 days' +%F)"
  printf 'WOOCOMMERCE_TODAY=%s\nWOOCOMMERCE_REVIEW=%s\n' "$(date -u +%F)" "$review"
} > "$env_out"
