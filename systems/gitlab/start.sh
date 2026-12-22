#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts GitLab CE with a personal access token for root (scopes api and sudo), the
# public group "example-group" with the project "example-group/example-project", and the user
# "example-user". The project has a file on main, the branch "release", and the branch "feature" with
# an open merge request and a pipeline that failed because its configuration is not valid.
# GitLab takes several minutes to start and needs about 4 GB of memory.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-gitlab
port=$(free_port)
url="http://127.0.0.1:$port"

mapfile -t labels < <(label_args)
docker rm -fv "$name" >/dev/null 2>&1 || true
password=$(random_password)
# GitLab answers /-/readiness only to addresses on its monitoring allowlist, and requests through the
# published port come from the Docker bridge. The port is bound to 127.0.0.1 only.
config="external_url '$url'; nginx['listen_port'] = 80; puma['worker_processes'] = 0;
sidekiq['concurrency'] = 5; prometheus_monitoring['enable'] = false; gitlab_kas['enable'] = false;
registry['enable'] = false; gitlab_rails['initial_root_password'] = '$password';
gitlab_rails['monitoring_whitelist'] = ['0.0.0.0/0']"
docker run -d --name "$name" "${labels[@]}" --shm-size 256m -p "127.0.0.1:$port:80" \
  -e GITLAB_OMNIBUS_CONFIG="$config" "$image" >/dev/null

if ! wait_for 900 GitLab curl -fsS "$url/-/readiness"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

token=glpat-$(python3 -c 'import secrets; print(secrets.token_urlsafe(20))')
docker exec "$name" gitlab-rails runner "
t = User.find_by_username('root').personal_access_tokens.create!(name: 'incentru-test', scopes: [:api, :sudo],
  expires_at: 30.days.from_now)
t.set_token('$token')
t.save!
" >/dev/null

api() {
  curl -fsS -H "PRIVATE-TOKEN: $token" -H 'Content-Type: application/json' -X POST -d "$2" "$url/api/v4$1" | jq -r .id
}
group=$(api /groups '{"name": "Example Group", "path": "example-group", "visibility": "public"}')
project=$(api /projects "{\"name\": \"Example Project\", \"path\": \"example-project\", \"namespace_id\": $group}")
user=$(api /users "{\"username\": \"example-user\", \"name\": \"Example User\", \"email\": \"user@example.org\",
  \"password\": \"$password\", \"skip_confirmation\": true}")

api "/projects/$project/repository/files/README.md" \
  '{"branch": "main", "content": "Example project", "commit_message": "Add a readme"}' >/dev/null
api "/projects/$project/repository/branches" '{"branch": "release", "ref": "main"}' >/dev/null
api "/projects/$project/repository/files/.gitlab-ci.yml" '{"branch": "feature", "start_branch": "main",
  "content": "job:\n  bogus: 1\n", "commit_message": "Add a pipeline"}' >/dev/null
api "/projects/$project/merge_requests" \
  '{"source_branch": "feature", "target_branch": "main", "title": "Add a pipeline"}' >/dev/null
failed_pipeline() {
  curl -fsS -H "PRIVATE-TOKEN: $token" "$url/api/v4/projects/$project/pipelines?status=failed" | jq -e 'length > 0'
}
wait_for 120 "The failed pipeline" failed_pipeline

printf 'GITLAB_URL=%s\nGITLAB_TOKEN=%s\nGITLAB_GROUP_ID=%s\nGITLAB_PROJECT_ID=%s\nGITLAB_USER_ID=%s\nGITLAB_USERNAME=example-user\n' \
  "$url" "$token" "$group" "$project" "$user" > "$env_out"
