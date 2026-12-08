#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Synapse for the server name example.org with a server administrator (example-admin), its
# access token, and one room with an alias.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-synapse
data=${RUNNER_TEMP:-${TMPDIR:-/tmp}}/$name
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -f "$name" >/dev/null 2>&1 || true
rm -rf "$data"
mkdir -p "$data"

# The container runs as the current user, so the data directory can be removed without it.
user=(-e "UID=$(id -u)" -e "GID=$(id -g)")
docker run --rm "${labels[@]}" "${user[@]}" -e SYNAPSE_SERVER_NAME=example.org -e SYNAPSE_REPORT_STATS=no \
  -v "$data:/data" "$image" generate >/dev/null
docker run -d --name "$name" "${labels[@]}" "${user[@]}" -p "127.0.0.1:$port:8008" \
  -v "$data:/data" "$image" >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 180 Synapse curl -fsS "$url/health"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

password=$(python3 -c 'import secrets; print(secrets.token_urlsafe(24))')
docker exec "$name" register_new_matrix_user -c /data/homeserver.yaml -u example-admin -p "$password" -a http://localhost:8008 >/dev/null
token=$(curl -fsS -X POST "$url/_matrix/client/v3/login" \
  -d "$(python3 -c 'import json, sys; print(json.dumps({"type": "m.login.password", "identifier": {"type": "m.id.user", "user": "example-admin"}, "password": sys.argv[1]}))' "$password")" |
  python3 -c 'import json, sys; print(json.load(sys.stdin)["access_token"])')
alias_name=example-$(python3 -c 'import secrets; print(secrets.token_hex(4))')
room=$(curl -fsS -X POST "$url/_matrix/client/v3/createRoom" -H "Authorization: Bearer $token" \
  -d "{\"name\": \"Example room\", \"room_alias_name\": \"$alias_name\"}" |
  python3 -c 'import json, sys; print(json.load(sys.stdin)["room_id"])')

printf 'MATRIX_URL=%s\nMATRIX_TOKEN=%s\nMATRIX_ROOM=%s\nMATRIX_ALIAS=#%s:example.org\nMATRIX_ADMIN=@example-admin:example.org\n' \
  "$url" "$token" "$room" "$alias_name" > "$env_out"
