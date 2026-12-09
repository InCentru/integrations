#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Mattermost with a PostgreSQL database, a system administrator (example-admin) and its
# personal access token, the team "example-team" with the channel "example-channel", and a team
# member (example-member) who is not in that channel.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-mattermost
db=$name-db
network=$name
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -f "$name" "$db" >/dev/null 2>&1 || true
docker network rm "$network" >/dev/null 2>&1 || true
docker network create "${labels[@]}" "$network" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$db" "${labels[@]}" --network "$network" \
  -e POSTGRES_USER=mattermost -e POSTGRES_PASSWORD="$db_password" -e POSTGRES_DB=mattermost \
  postgres:17-alpine >/dev/null
if ! wait_for 120 PostgreSQL docker exec "$db" pg_isready -U mattermost -d mattermost; then
  docker logs --tail 50 "$db" >&2
  exit 1
fi

url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$network" -p "127.0.0.1:$port:8065" \
  -e MM_SQLSETTINGS_DRIVERNAME=postgres \
  -e MM_SQLSETTINGS_DATASOURCE="postgres://mattermost:$db_password@$db:5432/mattermost?sslmode=disable" \
  -e MM_SERVICESETTINGS_SITEURL="$url" -e MM_SERVICESETTINGS_ENABLELOCALMODE=true \
  -e MM_SERVICESETTINGS_ENABLEUSERACCESSTOKENS=true \
  "$image" >/dev/null
if ! wait_for 300 Mattermost curl -fsS "$url/api/v4/system/ping"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

mmctl() {
  docker exec "$name" mmctl --local "$@"
}
password=$(python3 -c 'import secrets; print(secrets.token_urlsafe(18))')
mmctl user create --system-admin --username example-admin --email admin@example.org --password "$password" >/dev/null
mmctl user create --username example-member --email member@example.org --password "$password" >/dev/null
mmctl team create --name example-team --display-name 'Example Team' >/dev/null
mmctl team users add example-team example-admin example-member >/dev/null
mmctl channel create --team example-team --name example-channel --display-name 'Example Channel' >/dev/null
token=$(mmctl token generate example-admin incentru-test --json | jq -r '.[0].token')

api() {
  curl -fsS -H "Authorization: Bearer $token" "$url/api/v4$1" | jq -r .id
}
team=$(api /teams/name/example-team)
channel=$(api "/teams/$team/channels/name/example-channel")
member=$(api /users/username/example-member)

printf 'MATTERMOST_URL=%s\nMATTERMOST_TOKEN=%s\nMATTERMOST_TEAM_ID=%s\nMATTERMOST_CHANNEL_ID=%s\nMATTERMOST_MEMBER_ID=%s\n' \
  "$url" "$token" "$team" "$channel" "$member" > "$env_out"
