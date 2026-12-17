#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Plausible Community Edition (the given image) with its PostgreSQL and ClickHouse
# databases on one network, creates the user "jane@example.org", the site "example.org" and a
# Stats API key, and records five page views from four visitors to the site.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
prefix=incentru-test-plausible
port=$(free_port)

mapfile -t labels < <(label_args)
"$here/stop.sh"
docker network create "${labels[@]}" "$prefix" >/dev/null

docker run -d --name "$prefix-db" "${labels[@]}" --network "$prefix" \
  -e POSTGRES_PASSWORD=postgres postgres:16-alpine >/dev/null
docker run -d --name "$prefix-events" "${labels[@]}" --network "$prefix" \
  -e CLICKHOUSE_USER=plausible -e CLICKHOUSE_PASSWORD=plausible \
  clickhouse/clickhouse-server:24.12-alpine >/dev/null
wait_for 120 PostgreSQL docker exec "$prefix-db" pg_isready -U postgres
wait_for 120 ClickHouse docker exec "$prefix-events" clickhouse-client --user plausible --password plausible -q 'select 1'

secret=$(python3 -c 'import base64, os; print(base64.b64encode(os.urandom(48)).decode())')
vault=$(python3 -c 'import base64, os; print(base64.b64encode(os.urandom(32)).decode())')
docker run -d --name "$prefix-app" "${labels[@]}" --network "$prefix" -p "127.0.0.1:$port:8000" \
  -e BASE_URL="http://127.0.0.1:$port" -e SECRET_KEY_BASE="$secret" -e TOTP_VAULT_KEY="$vault" \
  -e DISABLE_REGISTRATION=invite_only \
  -e DATABASE_URL="postgres://postgres:postgres@$prefix-db:5432/plausible_db" \
  -e CLICKHOUSE_DATABASE_URL="http://plausible:plausible@$prefix-events:8123/plausible_events_db" \
  "$image" sh -c '/entrypoint.sh db createdb && /entrypoint.sh db migrate && /entrypoint.sh run' >/dev/null

url="http://127.0.0.1:$port"
if ! wait_for 300 Plausible curl -fsS "$url/api/health"; then
  docker logs --tail 50 "$prefix-app" >&2
  exit 1
fi

# Create the user, the site and the Stats API key inside the running release.
key=$(python3 -c 'import secrets; print(secrets.token_urlsafe(48))')
docker exec -i "$prefix-app" sh -c 'cat > /tmp/seed.exs' <<EOF
user = Plausible.Auth.User.new(%{name: "Jane Doe", email: "jane@example.org", password: "example-pass-123", password_confirmation: "example-pass-123"}) |> Plausible.Repo.insert!()
{:ok, team} = Plausible.Teams.get_or_create(user)
team = Plausible.Repo.get!(Plausible.Teams.Team, team.id)
{:ok, _} = Plausible.Sites.create(user, %{"domain" => "example.org", "timezone" => "UTC"}, team)
{:ok, _} = Plausible.Auth.create_stats_api_key(user, team, "incentru", "$key")
EOF
if ! docker exec "$prefix-app" /app/bin/plausible rpc 'Code.eval_file("/tmp/seed.exs")' >/dev/null; then
  docker logs --tail 50 "$prefix-app" >&2
  exit 1
fi

# Four visitors (one country, three sources) make four visits and five page views.
# Plausible drops events for a site it has not cached yet (the cache refreshes every few seconds),
# and answers 202 anyway, so an event is sent again until the answer lacks x-plausible-dropped.
send() { # <browser tag> <visitor address> <page> [<referrer>]
  local deadline=$((SECONDS + 90)) headers
  while :; do
    headers=$(curl -fsS --max-time 20 -D - -o /dev/null "$url/api/event" \
      -H "User-Agent: Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36 $1" \
      -H "X-Forwarded-For: $2" -H 'Content-Type: application/json' \
      -d "{\"name\":\"pageview\",\"domain\":\"example.org\",\"url\":\"https://example.org$3\"${4:+,\"referrer\":\"$4\"}}")
    if ! grep -qi '^x-plausible-dropped' <<<"$headers"; then
      return 0
    fi
    if [ "$SECONDS" -ge "$deadline" ]; then
      echo "Plausible dropped the event for $3" >&2
      return 1
    fi
    sleep 3
  done
}
send a 81.2.69.142 / https://www.google.com/
send a 81.2.69.142 /pricing
send b 2.125.160.216 / https://news.example.com/story
send c 81.2.69.142 /blog/hello
send d 81.2.69.142 /pricing

seen() {
  curl -fsS --max-time 20 "$url/api/v2/query" -H "Authorization: Bearer $key" -H 'Content-Type: application/json' \
    -d '{"site_id":"example.org","metrics":["pageviews"],"date_range":"day"}' | grep -q '"metrics":\[5\]'
}
if ! wait_for 60 "the recorded visits" seen; then
  docker logs --tail 50 "$prefix-app" >&2
  exit 1
fi
printf 'PLAUSIBLE_URL=%s\nPLAUSIBLE_KEY=%s\nPLAUSIBLE_SITE=example.org\nPLAUSIBLE_TODAY=%s\nPLAUSIBLE_YESTERDAY=%s\n' "$url" "$key" "$(date -u +%F)" "$(date -u -d yesterday +%F)" > "$env_out"
