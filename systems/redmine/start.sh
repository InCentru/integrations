#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Redmine with an SQLite database, its default data (trackers, statuses, priorities and
# roles), the REST API turned on, and the project "example-project" with every tracker. The
# administrator is "admin"; the env file gets its API key.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-redmine
port=$(free_port)

mapfile -t labels < <(label_args)
docker rm -fv "$name" >/dev/null 2>&1 || true
docker run -d --name "$name" "${labels[@]}" -p "127.0.0.1:$port:3000" "$image" >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 300 Redmine curl -fsS "$url/"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi

docker exec -e REDMINE_LANG=en "$name" bin/rake redmine:load_default_data >/dev/null
token=$(docker exec "$name" bin/rails runner '
Setting.rest_api_enabled = "1"
admin = User.find_by_login("admin")
admin.update!(must_change_passwd: false)
Project.create!(name: "Example Project", identifier: "example-project", tracker_ids: Tracker.pluck(:id),
                enabled_module_names: %w[issue_tracking])
group = Group.create!(lastname: "Example Support")
puts "#{admin.api_key} #{group.id}"
' | tail -n 1)

printf 'REDMINE_URL=%s\nREDMINE_TOKEN=%s\nREDMINE_PROJECT=example-project\nREDMINE_ROLE=Developer\nREDMINE_GROUP_ID=%s\n' \
  "$url" "${token% *}" "${token#* }" > "$env_out"
