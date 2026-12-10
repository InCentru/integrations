#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts WordPress with MariaDB, an administrator (example-admin) with an application password, pretty
# permalinks, and two comments waiting for moderation.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-wordpress
db=$name-db
network=$name
cli_image=wordpress:cli-3.0.1
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -f "$name" "$db" >/dev/null 2>&1 || true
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

# WordPress gives out application passwords only over https, or on a site that says it is local.
url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$network" -p "127.0.0.1:$port:80" \
  -e WORDPRESS_DB_HOST="$db" -e WORDPRESS_DB_USER=wordpress -e WORDPRESS_DB_PASSWORD="$db_password" \
  -e WORDPRESS_DB_NAME=wordpress -e WORDPRESS_CONFIG_EXTRA="define('WP_ENVIRONMENT_TYPE', 'local');" \
  "$image" >/dev/null
if ! wait_for 120 'The WordPress files' docker exec "$name" test -f /var/www/html/wp-config.php; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

wp() {
  docker run --rm "${labels[@]}" --network "$network" --volumes-from "$name" --user 33:33 \
    -e WORDPRESS_DB_HOST="$db" -e WORDPRESS_DB_USER=wordpress -e WORDPRESS_DB_PASSWORD="$db_password" \
    -e WORDPRESS_DB_NAME=wordpress "$cli_image" wp "$@"
}
admin_password=$(python3 -c 'import secrets; print(secrets.token_urlsafe(18))')
wp core install --url="$url" --title='Example Org' --admin_user=example-admin \
  --admin_password="$admin_password" --admin_email=admin@example.org --skip-email >/dev/null
wp rewrite structure '/%postname%/' >/dev/null
app_password=$(wp user application-password create example-admin incentru --porcelain)
post=$(wp post list --post_type=post --format=ids | awk '{print $1}')
wp comment create --comment_post_ID="$post" --comment_approved=0 --comment_author='Sam Example' \
  --comment_author_email=sam@example.org --comment_author_IP=192.0.2.10 \
  --comment_content='Thanks, this helped me set up my site.' >/dev/null
wp comment create --comment_post_ID="$post" --comment_approved=0 --comment_author='Cheap Pills' \
  --comment_author_email=offers@example.net --comment_author_IP=198.51.100.7 \
  --comment_content='Great offers at example.net, click now!' >/dev/null

if ! wait_for 120 'The WordPress REST API' curl -fsS -u "example-admin:$app_password" \
  "$url/wp-json/wp/v2/users/me?context=edit"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

printf 'WORDPRESS_URL=%s\nWORDPRESS_USER=example-admin\nWORDPRESS_APP_PASSWORD=%s\n' "$url" "$app_password" > "$env_out"
