#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Nextcloud with an SQLite database and an administrator (example-admin).
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-nextcloud
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -f "$name" >/dev/null 2>&1 || true
# A leading letter keeps the password from starting with '-', which the installer would read as an option.
password=p$(python3 -c 'import secrets; print(secrets.token_urlsafe(18))')
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:80" \
  -e SQLITE_DATABASE=nextcloud -e NEXTCLOUD_ADMIN_USER=example-admin -e NEXTCLOUD_ADMIN_PASSWORD="$password" \
  -e NEXTCLOUD_TRUSTED_DOMAINS="127.0.0.1 127.0.0.1:$port" \
  "$image" >/dev/null

url="http://127.0.0.1:$port"
installed() {
  grep -q '"installed":true' <<<"$(curl -fsS "$url/status.php")"
}
# The installation goes on for a while after status.php reports it, so wait for the user API too.
if ! wait_for 300 Nextcloud installed ||
  ! wait_for 120 'The Nextcloud user API' curl -fsS -u "example-admin:$password" -H 'OCS-APIRequest: true' \
    "$url/ocs/v1.php/cloud/users?format=json"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

printf 'NEXTCLOUD_URL=%s\nNEXTCLOUD_USER=example-admin\nNEXTCLOUD_PASSWORD=%s\n' "$url" "$password" > "$env_out"
