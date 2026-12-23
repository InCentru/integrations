# Cloudflare

See Cloudflare domains, DNS records and certificates, change DNS records, clear the cache and read firewall events.

To connect, create a Cloudflare API token with only the permissions you want your AI to use and paste it into the connection; the setup steps below say where. Cloudflare has no sandbox, so the tests run on recorded answers and there are no live scenarios.

<!-- generated below: do not edit -->

<a id="cloudflare"></a>

## Reference

See Cloudflare domains, DNS records and certificates, change DNS records, clear the cache and read firewall events.

Key `cloudflare`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Cloudflare, click your profile icon at the top right, then Settings → API tokens.
2. Click Create token. Type incentru as the token name, then under Policies choose Start from scratch and Start with a Zone policy.
3. Under Permissions add these, one row each: Zone → Zone → Read, Zone → DNS → Edit, Zone → SSL and Certificates → Read, Zone → Cache Purge → Purge, Zone → Analytics → Read and Zone → Zone Settings → Edit. Leave out the ones you do not want your AI to use: DNS → Edit lets it change DNS records, Zone Settings → Edit lets it change the security level.
4. Choose which domains the token covers: all zones, or only the domains your AI may work with.
5. Click Continue to summary, then Create token, copy the token and paste it here. Cloudflare shows it only once.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `api_token` (API token) | string | required, secret | A Cloudflare API token that may read your domains and, for the actions you want, change DNS records, clear the cache and change settings. |
| `api_url` (API address) | url | advanced | Only when Cloudflare gives you another API address. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `create_dns_record` (Add a DNS record) | changes | Adds a DNS record to a domain and returns it with its id. An A or CNAME record can be proxied through Cloudflare. |
| `delete_dns_record` (Delete a DNS record) | changes | Deletes a DNS record and returns the values it had, so it can be added again. |
| `firewall_events` (Show firewall events) | reads | Lists what Cloudflare's firewall did to requests to a domain, newest first: the action (such as block or challenge), which feature decided, the page asked for, the country and the visitor's address. By default the last 24 hours; availability and the longest range depend on the plan. |
| `get_dns_record` (Show a DNS record) | reads | Shows one DNS record. |
| `get_security_level` (Show the security level) | reads | Shows a domain's security level: off, essentially_off, low, medium, high or under_attack. |
| `list_certificates` (List certificates) | reads | Lists the certificates Cloudflare issues: of one domain when zone is given, otherwise of every domain the token can see (up to 200 domains). Each has its type, status, the host names it covers, who issued it and when it expires. |
| `list_dns_records` (List DNS records) | reads | Lists DNS records: of one domain when zone is given, otherwise of every domain the token can see (up to 200 domains). Optionally only records of a type, name or content. Each record has its id, domain, name, type, content, whether Cloudflare proxies it, its time to live and its comment. |
| `list_domains` (List domains) | reads | Lists the domains (zones) the token can see: status, plan and name servers, 50 a page. Optionally only those matching a name or a status. |
| `purge_cache` (Clear cached pages) | changes | Clears Cloudflare's cached copies of up to 100 addresses, so visitors get the current version. Each address is a full URL such as https://www.example.org/pricing. |
| `purge_everything` (Clear the whole cache) | changes | Clears everything Cloudflare has cached for a domain. Until it fills up again, every visit goes to the website's own server, which can slow the site down. Always waits for a person's approval. |
| `set_security_level` (Set the security level) | changes | Sets how strictly Cloudflare challenges visitors: essentially_off, low, medium (the usual), high or under_attack, which shows every visitor a check page and is meant for an attack in progress. off is only for some plans. Returns the level it was before. |
| `update_dns_record` (Change a DNS record) | changes | Changes a DNS record: only the values given are changed, the rest stay as they are. Shows the old and new values first. |

**Privacy defaults** on this connector's connections

- personal: `client_ip`
- identifier: `id`, `ray`, `record_id`, `rule`, `user_agent`, `zone_id`
- text: `comment`, `path`, `query`
- organisational: `action`, `asn`, `authority`, `certificates`, `content`, `count`, `country`, `created`, `deleted`, `domains_seen`, `domains`, `editable`, `events`, `expires`, `host`, `hosts`, `level`, `modified`, `name_servers`, `name`, `next_page`, `ok`, `paused`, `plan`, `previous`, `priority`, `proxied`, `purged_everything`, `purged`, `record`, `records`, `source`, `status`, `time`, `ttl`, `type`, `updated`, `valid_days`, `was`, `zone`
- `client_ip` hides behind a `value` placeholder
- recommended preset for new connections: `hide-people`

## Tested with

- Cloudflare API v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
