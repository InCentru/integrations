# Plausible

See how many people visit your website with Plausible Analytics: visitors, top pages, where visitors come from, countries, visits over time and who is on the site now. Read only.

## How to connect

1. Sign in to Plausible, click your account name at the top right and open Settings → API Keys.
2. Click New API Key, choose Stats API, give it a name such as incentru and click Create API Key. Copy the key at once: Plausible shows it only once.
3. In incentru, paste the key, and type the website as Plausible shows it, such as `example.org`.
4. If you run Plausible on your own server (Community Edition), open Advanced and give its address, such as `https://stats.example.org`. Leave it as it is for plausible.io.

The key can only read numbers. On plausible.io the Stats API needs a Business plan.

## Running the live scenarios

The live scenarios run against Plausible Community Edition in containers: PostgreSQL, ClickHouse and Plausible on one network. `systems/plausible/start.sh` creates a user, the site `example.org` and a Stats API key, records five page views from four visitors, and writes `PLAUSIBLE_URL`, `PLAUSIBLE_KEY`, `PLAUSIBLE_SITE`, `PLAUSIBLE_TODAY` and `PLAUSIBLE_YESTERDAY` to a file. Starting takes a minute or two.

```
systems/plausible/start.sh ghcr.io/plausible/community-edition:v3.2.2 plausible.env
incentru connector test --live --env-file plausible.env integrations/plausible
systems/plausible/stop.sh
```

Or run `scripts/test-live.sh plausible`, which does all three.

<!-- generated below: do not edit -->

<a id="plausible"></a>

## Reference

See visitors, top pages, where visitors come from, countries and visits over time in Plausible Analytics. Read only.

Key `plausible`, declarative module, version 1.5.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Plausible, choose the team your website belongs to and open the page with the link by the key field. A key sees only the websites of the team chosen when it is made.
2. Click New API Key, choose Stats API, type incentru as the name and click Create API Key. Copy the key at once: Plausible shows it only once.
3. Type the website as Plausible shows it, such as example.org.
4. If you run Plausible on your own server, open Advanced and give its address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `site` (Website) | string |  | The website to read, written as it is in Plausible, without https:// and without a path. |
| `api_key` (Stats API key) | string | secret | A key that lets incentru read your website's numbers. It cannot change anything. |
| `base_url` (Plausible address) | url | advanced | Only when you run Plausible on your own server: its address, such as https://stats.example.org. Leave as it is for plausible.io. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `current_visitors` (See who is on the website now) | reads | Shows how many people are on the website right now: visitors who viewed a page in the last 5 minutes. |
| `top_countries` (See which countries visitors are in) | reads | Lists the countries visitors were in over a stretch of time, busiest first. |
| `top_pages` (See the most visited pages) | reads | Lists the website's most visited pages in a period, by path (such as /pricing), with visitors and page views. |
| `top_sources` (See where visitors come from) | reads | Lists where visitors came from in a period, busiest first: Google, other websites, or Direct / None (typed address or bookmark). |
| `visitors` (See visitors) | reads | Visitors, visits, page views, bounce rate (% of one-page visits) and average visit seconds for a period, and for the equal period just before. |
| `visits_over_time` (See visits over time) | reads | Visitors, visits and page views per day, week or month, oldest first; empty days show zeros. A week or month is named by its first day (weeks start Monday). |

**Privacy defaults** on this connector's connections

- text: `page`
- organisational: `bounce_rate`, `count`, `country`, `date`, `from`, `interval`, `pageviews`, `source`, `to`, `visit_duration`, `visitors`, `visits`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Plausible 3.2.2, live
- Plausible API Stats API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
