#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts an ntfy server with no authentication: every topic is open.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-ntfy
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" >/dev/null 2>&1 || true
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:80" "$image" serve >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 60 ntfy curl -fsS "$url/v1/health"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi
printf 'NTFY_URL=%s\n' "$url" > "$env_out"
