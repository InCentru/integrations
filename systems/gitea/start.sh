#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Gitea with an SQLite database, a site administrator, the organisation "example-org" with a
# team "developers" and a repository "example-org/example-repo", which has an open pull request
# and a fork, "example-admin/example-repo".
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-gitea
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" >/dev/null 2>&1 || true
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:3000" \
  -e GITEA__security__INSTALL_LOCK=true -e GITEA__database__DB_TYPE=sqlite3 \
  -e GITEA__server__ROOT_URL="http://127.0.0.1:$port/" \
  "$image" >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 180 Gitea curl -fsS "$url/api/healthz"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

password=$(random_password)
docker exec -u git "$name" gitea admin user create --admin --username example-admin \
  --email admin@example.org --password "$password" --must-change-password=false >/dev/null
token=$(docker exec -u git "$name" gitea admin user generate-access-token --username example-admin \
  --token-name incentru-test --scopes all --raw)

api() {
  local path=$1 body=$2
  curl -fsS -H "Authorization: token $token" -H 'Content-Type: application/json' \
    -X POST -d "$body" "$url/api/v1$path" >/dev/null
}
api /orgs '{"username": "example-org"}'
api /orgs/example-org/teams '{"name": "developers", "permission": "write", "includes_all_repositories": true, "units": ["repo.code", "repo.issues"]}'
api /orgs/example-org/repos '{"name": "example-repo", "auto_init": true, "default_branch": "main"}'
api /repos/example-org/example-repo/contents/footer.txt \
  '{"content": "Rm9vdGVyCg==", "message": "Add a footer", "branch": "main", "new_branch": "feature"}'
api /repos/example-org/example-repo/pulls '{"head": "feature", "base": "main", "title": "Add a footer"}'
api /repos/example-org/example-repo/forks '{}'

printf 'GITEA_URL=%s\nGITEA_TOKEN=%s\nGITEA_ORG=example-org\n' "$url" "$token" > "$env_out"
