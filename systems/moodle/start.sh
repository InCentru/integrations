#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Moodle with PostgreSQL. Moodle has no image with its code in it, so the script downloads the
# release, checks its checksum and installs it into the PHP image that Moodle publishes. It makes an
# integration user with the Manager role and a token for a service with every function the integration
# uses, a teacher (ada.teacher@example.org) with a token for the built-in mobile service, and sample
# data: a category, a course with three students (one active, one who last opened it 40 days ago, one
# who never signed in), an assignment with a submission to grade, a quiz and announcements, a course
# past its end date that is still visible, and a cohort.
# Usage: start.sh <image> <env-file> <version>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2 version=$3
name=incentru-test-moodle
port=$(free_port)
url="http://127.0.0.1:$port"

case $version in
  5.3.2) branch=stable503 sum=69ba3599264548129277efa3cc1a728c866d05e6ed67d810b4c04f2986b6d9ce ;;
  5.2.6) branch=stable502 sum=11f60ec09ffc1566e591c2062b17bb48a5c9271efb0e0435a43651ae621d7e7a ;;
  *) echo "no checksum is known for Moodle $version" >&2; exit 1 ;;
esac

mapfile -t labels < <(label_args)
"$here/stop.sh"
download=$(mktemp -d)
trap 'rm -rf "$download"' EXIT
curl -fsSL --retry 3 --max-time 300 -o "$download/moodle.tgz" \
  "https://download.moodle.org/download.php/direct/$branch/moodle-$version.tgz"
echo "$sum  $download/moodle.tgz" | sha256sum -c --quiet -

docker network create "${labels[@]}" "$name" >/dev/null
db_password=$(random_password)
docker run -d --name "$name-db" "${labels[@]}" --network "$name" -e POSTGRES_USER=moodle \
  -e POSTGRES_PASSWORD="$db_password" -e POSTGRES_DB=moodle postgres:17.12-alpine \
  -c fsync=off -c synchronous_commit=off >/dev/null
docker run -d --name "$name" "${labels[@]}" --network "$name" -p "127.0.0.1:$port:80" \
  -e APACHE_DOCUMENT_ROOT=/var/www/html/public "$image" >/dev/null

docker exec -i "$name" tar xz -C /var/www/html --strip-components=1 --no-same-owner < "$download/moodle.tgz"
docker exec "$name" sh -c 'mkdir -p /var/www/moodledata && chown www-data /var/www/moodledata'
docker exec -e COMPOSER_ALLOW_SUPERUSER=1 "$name" composer install -d /var/www/html --no-dev \
  --classmap-authoritative --no-interaction -q
wait_for 60 PostgreSQL docker exec "$name-db" pg_isready -h 127.0.0.1 -U moodle
if ! docker exec -w /var/www/html "$name" php admin/cli/install.php --non-interactive --agree-license \
  --lang=en --wwwroot="$url" --dataroot=/var/www/moodledata --dbtype=pgsql --dbhost="$name-db" \
  --dbname=moodle --dbuser=moodle --dbpass="$db_password" --fullname='Example Org School' \
  --shortname=ExampleOrg --adminuser=admin --adminpass="$(random_password)-A1" \
  --adminemail=admin@example.org --supportemail=support@example.org > "$download/install.log" 2>&1; then
  tail -n 40 "$download/install.log" >&2
  exit 1
fi
docker exec "$name" sh -c 'chmod 644 /var/www/html/config.php && chown -R www-data /var/www/moodledata'
if ! docker exec -i -u www-data -w /var/www/html "$name" php < "$here/sample.php" 2> "$download/sample.log" \
  | grep '^MOODLE_' > "$env_out" || ! grep -q '^MOODLE_COHORT_ID=' "$env_out"; then
  echo "Moodle did not take the sample data" >&2
  tail -n 20 "$download/sample.log" >&2
  exit 1
fi
printf 'MOODLE_URL=%s\n' "$url" >> "$env_out"
wait_for 60 Moodle curl -fsS "$url/login/index.php"
