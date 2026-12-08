#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Grafana with a random admin password, a service account with the Admin role and a token for
# it, and a team named Example Platform (Grafana makes its creator, admin, a member of it). Writes the
# address, the token and the admin login to the env file.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-grafana
port=$(free_port)
password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')

mapfile -t labels < <(label_args)
docker rm -f "$name" >/dev/null 2>&1 || true
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:3000" \
  -e GF_SECURITY_ADMIN_USER=admin -e "GF_SECURITY_ADMIN_PASSWORD=$password" \
  "$image" >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 120 Grafana curl -fsS "$url/api/health"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

account=$(curl -fsS -u "admin:$password" -H 'Content-Type: application/json' \
  -d '{"name": "incentru-test", "role": "Admin"}' "$url/api/serviceaccounts" |
  python3 -c 'import json, sys; print(json.load(sys.stdin)["id"])')
token=$(curl -fsS -u "admin:$password" -H 'Content-Type: application/json' \
  -d '{"name": "incentru-test"}' "$url/api/serviceaccounts/$account/tokens" |
  python3 -c 'import json, sys; print(json.load(sys.stdin)["key"])')
curl -fsS -u "admin:$password" -H 'Content-Type: application/json' \
  -d '{"name": "Example Platform"}' "$url/api/teams" >/dev/null
printf 'GRAFANA_URL=%s\nGRAFANA_TOKEN=%s\nGRAFANA_ADMIN_USER=admin\nGRAFANA_ADMIN_PASSWORD=%s\n' "$url" "$token" "$password" > "$env_out"
