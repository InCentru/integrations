#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Starts Zammad with PostgreSQL, Redis and memcached, and without Elasticsearch, email or background
# jobs. It makes an administrator (ada.admin@example.org) with an access token for everything the
# integration does, an agent token that may only work on tickets, and sample data: the agents
# ben.sample and cleo.sample, the customers ann.example (of Example Org) and dan.example, the groups
# "Users" and "Example Billing", a knowledge base with one public answer, and four tickets: one of
# ann.example that nobody took or answered for three days, one of ben.sample, one of ben.sample whose
# reminder is due, and one that is closed.
# Usage: start.sh <image> <env-file>
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
. "$here/../lib.sh"
image=$1 env_out=$2
name=incentru-test-zammad
port=$(free_port)

mapfile -t labels < <(label_args)
"$here/stop.sh"
docker network create "${labels[@]}" "$name" >/dev/null
docker volume create "${labels[@]}" "$name" >/dev/null

db_password=$(python3 -c 'import secrets; print(secrets.token_hex(16))')
docker run -d --name "$name-db" "${labels[@]}" --network "$name" -e POSTGRES_USER=zammad \
  -e POSTGRES_PASSWORD="$db_password" -e POSTGRES_DB=zammad_production postgres:17.12-alpine \
  -c fsync=off -c synchronous_commit=off >/dev/null
docker run -d --name "$name-redis" "${labels[@]}" --network "$name" redis:8.12.2-alpine >/dev/null
docker run -d --name "$name-memcached" "${labels[@]}" --network "$name" memcached:1.6.47-alpine >/dev/null
wait_for 60 PostgreSQL docker exec "$name-db" pg_isready -h 127.0.0.1 -U zammad

settings=(-e TZ=UTC -e POSTGRESQL_HOST="$name-db" -e POSTGRESQL_USER=zammad -e POSTGRESQL_PASS="$db_password"
  -e POSTGRESQL_DB=zammad_production -e POSTGRESQL_DB_CREATE=false -e 'POSTGRESQL_OPTIONS=?pool=50'
  -e REDIS_URL="redis://$name-redis:6379" -e MEMCACHE_SERVERS="$name-memcached:11211"
  -e ELASTICSEARCH_ENABLED=false -v "$name:/opt/zammad/storage")
if ! docker run --name "$name-init" "${labels[@]}" --network "$name" --user 0:0 "${settings[@]}" "$image" \
  zammad-init >/dev/null 2>&1; then
  docker logs --tail 50 "$name-init" >&2
  exit 1
fi
url="http://127.0.0.1:$port"
docker run -d --name "$name" "${labels[@]}" --network "$name" -p "127.0.0.1:$port:3000" "${settings[@]}" \
  "$image" zammad-railsserver >/dev/null

password=$(random_password)
if ! docker exec -i -e PASSWORD="$password-A1" "$name" bundle exec rails r - <<'RUBY' | grep '^ZAMMAD_' > "$env_out"
UserInfo.current_user_id = 1
Setting.set('system_init_done', true)
Setting.set('time_accounting', true)
org = Organization.create!(name: 'Example Org')
billing = Group.create!(name: 'Example Billing', active: true)
users = Group.find_by!(name: 'Users')
# An outgoing channel that sends nothing, so replies by email are accepted.
channel = Channel.create!(area: 'Email::Account', active: true, group_id: users.id,
                          options: { inbound: { adapter: 'null', options: {} }, outbound: { adapter: 'null', options: {} } })
address = EmailAddress.create!(name: 'Example Helpdesk', email: 'help@example.org', channel_id: channel.id, active: true)
[users, billing].each { |g| g.update!(email_address_id: address.id) }
person = lambda do |first, last, roles, extra = {}|
  login = "#{first}.#{last}@example.org".downcase
  User.create!({ login: login, firstname: first, lastname: last, email: login, password: ENV.fetch('PASSWORD'), active: true,
                 roles: Role.where(name: roles) }.merge(extra))
end
full = { 'Users' => 'full', 'Example Billing' => 'full' }
ada = person.call('Ada', 'Admin', %w[Admin Agent])
ben = person.call('Ben', 'Sample', %w[Agent])
cleo = person.call('Cleo', 'Sample', %w[Agent])
[ada, ben, cleo].each { |u| u.group_names_access_map = full; u.save! }
ann = person.call('Ann', 'Example', %w[Customer], organization: org)
dan = person.call('Dan', 'Example', %w[Customer])
token = lambda do |user, permissions|
  Token.create!(action: 'api', persistent: true, user: user, name: 'incentru', preferences: { permission: permissions }).token
end
ticket = lambda do |title, customer, state, owner, text, extra = {}|
  UserInfo.current_user_id = customer.id
  t = Ticket.create!({ title: title, group: users, customer: customer, owner: owner || User.find(1), state: Ticket::State.find_by!(name: state),
                       priority: Ticket::Priority.find_by!(name: '2 normal') }.merge(extra))
  Ticket::Article.create!(ticket: t, type: Ticket::Article::Type.find_by!(name: 'web'), sender: Ticket::Article::Sender.find_by!(name: 'Customer'),
                          from: customer.fullname, subject: title, body: text, internal: false, content_type: 'text/plain')
  t.reload
end
Ticket.where('id > 0').destroy_all
old = ticket.call('Screen flickers', ann, 'new', nil, 'The screen flickers since Monday.')
old.update_columns(created_at: 3.days.ago, updated_at: 3.days.ago, last_contact_at: 3.days.ago, last_contact_customer_at: 3.days.ago)
Ticket::Article.where(ticket_id: old.id).update_all(created_at: 3.days.ago)
bens = ticket.call('New keyboard', dan, 'open', ben, 'Please order a new keyboard.')
due = ticket.call('Call back about the invoice', ann, 'pending reminder', ben, 'Please call me next week.', pending_time: 1.day.ago)
closed = ticket.call('Password reset', dan, 'closed', cleo, 'I can not sign in.')
UserInfo.current_user_id = ada.id
locale = Locale.find_by!(locale: 'en-us')
kb = KnowledgeBase.create!(iconset: 'FontAwesome', color_highlight: '#38ae6a', color_header: '#f9fafb', color_header_link: '#000000',
                           homepage_layout: 'grid', category_layout: 'grid', custom_address: '',
                           kb_locales: [KnowledgeBase::Locale.new(system_locale: locale, primary: true)])
kbl = kb.kb_locales.first
category = KnowledgeBase::Category.create!(knowledge_base: kb, category_icon: 'f115',
                                           translations: [KnowledgeBase::Category::Translation.new(title: 'Computers', kb_locale: kbl)])
content = KnowledgeBase::Answer::Translation::Content.new(body: '<p>Restart the <b>client</b> and sign in again.</p>')
answer = KnowledgeBase::Answer.create!(category: category, translations: [
  KnowledgeBase::Answer::Translation.new(title: 'Reset the VPN', kb_locale: kbl, content: content)])
answer.update!(published_at: 1.day.ago)
everything = %w[ticket.agent admin.user admin.time_accounting knowledge_base.reader]
puts "ZAMMAD_TOKEN=#{token.call(ada, everything)}", "ZAMMAD_AGENT_TOKEN=#{token.call(ben, %w[ticket.agent])}"
{ OLD: old, BENS: bens, DUE: due, CLOSED: closed }.each { |k, t| puts "ZAMMAD_#{k}_TICKET=#{t.id}", "ZAMMAD_#{k}_NUMBER=#{t.number}" }
puts "ZAMMAD_BEN_ID=#{ben.id}", "ZAMMAD_CLEO_ID=#{cleo.id}", "ZAMMAD_ANN_ID=#{ann.id}"
RUBY
then
  echo "Zammad did not take the sample data" >&2
  exit 1
fi
if ! grep -q '^ZAMMAD_ANN_ID=' "$env_out"; then
  echo "Zammad did not take the sample data" >&2
  exit 1
fi
printf 'ZAMMAD_URL=%s\n' "$url" >> "$env_out"
if ! wait_for 180 Zammad curl -fsS "$url/api/v1/signshow"; then
  docker logs --tail 50 "$name" >&2
  exit 1
fi
