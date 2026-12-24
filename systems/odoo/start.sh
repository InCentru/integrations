#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Odoo Community with PostgreSQL and the Contacts, CRM, Sales, Invoicing and Employees apps,
# without Inventory. It makes an administrator (ada.admin@example.org) and a salesperson who may only
# sell (ben.sample@example.org), each with an API key, the user cleo.sample@example.org, and sample
# data: the company Example Org with the contact Ann Example, a product, two opportunities (one that
# closes this month and one nobody touched for 60 days), a quotation about to expire, an overdue
# invoice, a draft invoice, an unpaid credit note, a supplier bill, a lead, and two employees, one with a contract that ends in 20 days.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-odoo
port=$(free_port)

mapfile -t labels < <(label_args)
"$here/stop.sh"
docker network create "${labels[@]}" "$name" >/dev/null
docker volume create "${labels[@]}" "$name" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$name-db" "${labels[@]}" --network "$name" -e POSTGRES_USER=odoo \
  -e POSTGRES_PASSWORD="$db_password" -e POSTGRES_DB=postgres postgres:16-alpine \
  -c fsync=off -c synchronous_commit=off >/dev/null
wait_for 60 PostgreSQL docker exec "$name-db" pg_isready -h 127.0.0.1 -U odoo

settings=("${labels[@]}" --network "$name" -v "$name:/var/lib/odoo" -e HOST="$name-db" -e USER=odoo
  -e PASSWORD="$db_password")
if ! docker run --name "$name-init" "${settings[@]}" "$image" odoo -d odoo \
  -i contacts,crm,sale_management,account,hr --stop-after-init >/dev/null 2>&1; then
  docker logs --tail 50 "$name-init" >&2
  exit 1
fi
# The sample data goes in before the web server starts, so nothing else writes to the database.
if ! docker run -i --rm --name "$name-sample" "${settings[@]}" "$image" odoo shell -d odoo --no-http \
  < "$here/sample.py" 2>/dev/null | grep '^ODOO_' > "$env_out" || ! grep -q '^ODOO_CLEO_ID=' "$env_out"; then
  echo "Odoo did not take the sample data" >&2
  exit 1
fi
docker run -d --name "$name" "${settings[@]}" -p "127.0.0.1:$port:8069" "$image" odoo -d odoo \
  --db-filter='^odoo$' >/dev/null
url="http://127.0.0.1:$port"
printf 'ODOO_URL=%s\n' "$url" >> "$env_out"
if ! wait_for 120 Odoo curl -fsS "$url/web/health"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi
