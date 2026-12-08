#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Keycloak with the example realm (example-realm.json: realm "example", client "incentru").
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-keycloak
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -f "$name" >/dev/null 2>&1 || true
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:8080" \
  -e KC_BOOTSTRAP_ADMIN_USERNAME=admin -e KC_BOOTSTRAP_ADMIN_PASSWORD=admin \
  -e KEYCLOAK_ADMIN=admin -e KEYCLOAK_ADMIN_PASSWORD=admin \
  -v "$here/example-realm.json:/opt/keycloak/data/import/example-realm.json:ro" \
  "$image" start-dev --import-realm >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 300 Keycloak curl -fsS "$url/realms/example/.well-known/openid-configuration"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi
secret=$(python3 -c 'import json, sys; r = json.load(open(sys.argv[1])); print(next(c["secret"] for c in r["clients"] if c["clientId"] == "incentru"))' "$here/example-realm.json")
printf 'KEYCLOAK_URL=%s\nKEYCLOAK_CLIENT_SECRET=%s\n' "$url" "$secret" > "$env_out"
