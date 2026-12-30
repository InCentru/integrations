# Mailchimp

Read your audiences, the people in them and how your campaigns did, make draft newsletters, send tests, and send or schedule a campaign once a person approves it.

Sending a campaign and scheduling one always wait for your approval in the incentru Client, whatever else you have allowed. Your AI can make a draft on its own, but only you can let it go out.

## Connect

1. Sign in to Mailchimp, click your profile picture and choose Profile.
2. Open Extras → API keys and click Create A Key. Copy the key.
3. Paste it into incentru. The key ends with a dash and a code such as `-us21`; incentru uses the code to find your account, so copy the whole key.

A key can do everything you can in Mailchimp. Delete it on the same page whenever you want to stop incentru.

## Live scenarios

The scenarios in `tests/live` run against a real Mailchimp account. A free account is enough. They only read, and make one draft campaign that is never sent. They send nothing to anyone, add nobody and unsubscribe nobody.

You need an audience (every account has one) and a reply-to address that Mailchimp has verified for the account. Put these in a file, one `NAME=value` line each:

```text
MAILCHIMP_API_KEY=your API key, with the code at its end
MAILCHIMP_AUDIENCE_ID=the audience's id (Audience → Settings → Audience name and defaults)
MAILCHIMP_REPLY_TO=an email address Mailchimp has verified for the account
```

Then run:

```sh
incentru connector test --live --env-file <file> integrations/mailchimp
```

Each run leaves one draft named "Example news" followed by a run number. Delete the drafts under Campaigns in Mailchimp when you are done.

<!-- generated below: do not edit -->

<a id="mailchimp"></a>

## Reference

Read audiences, people and campaign results, make draft newsletters, send tests, and send or schedule a campaign once a person approves it.

Key `mailchimp`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Mailchimp and open the page with the link by the API key field. Under Your API Keys click Create A Key and type incentru as the name.
2. Copy the whole key, with the code after its last dash (such as us21): incentru uses it to find your account. A key made since 22 June 2026 ends after a year, so note the day and make a new one before it.
3. A key can do everything its owner can. Delete it on the same page whenever you want to stop incentru.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `api_key` (API key) | string | required, secret | A long key that ends with a dash and a short code, such as -us21. It lets incentru read and change what the person who made it can. |
| `api_address` (API address) | url | advanced | Leave empty. incentru works the address out from the end of your API key, such as us21. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_member` (Add a person to an audience) | changes | Adds a person to an audience as pending: Mailchimp emails them to confirm, and they get newsletters only once they do. |
| `campaign_report` (Show a campaign's results) | reads | Shows how a sent campaign did: how many emails went out, opens, clicks, bounces, unsubscribes and spam complaints. |
| `create_campaign` (Make a draft campaign) | changes | Makes a draft campaign for an audience: subject, sender and content as plain text or simple HTML. It only makes the draft: nothing is sent. |
| `find_members` (Find people) | reads | Finds people by email address or by first or last name, in one audience or in every audience. |
| `get_campaign` (Show one campaign) | reads | Shows one campaign: its status, audience, how many people it goes to, subject, sender and, once it is sent, when. |
| `get_member` (Show one person) | reads | Shows one person in an audience: status, name, tags, when they signed up and last changed, and why they unsubscribed, if they did. |
| `list_audiences` (List audiences) | reads | Lists the audiences (newsletter mailing lists) with how many are subscribed and unsubscribed, and when a campaign last went out. |
| `list_campaigns` (List campaigns) | reads | Lists campaigns, newest first, with status, audience, send date, opens and clicks. Can be limited by status, audience and send date. |
| `list_members` (List the people in an audience) | reads | Lists people in one audience, or in all of them, latest changes first, with status and last change. Can filter by status and by date of change. |
| `list_unsubscribes` (List who unsubscribed) | reads | Lists who unsubscribed from an audience since a date, newest first, with their reason. Give a campaign to also read the reasons given for it. |
| `schedule_campaign` (Schedule a campaign) | changes | Schedules a draft campaign to its whole audience, after the person approves it; it can be unscheduled until sending starts. UTC, on a quarter hour. |
| `send_campaign` (Send a campaign now) | changes | Sends a draft campaign to its whole audience right away, after the person approves it. Emails can't be recalled once they are on their way. |
| `send_test_email` (Send a test email) | changes | Sends a test copy of a campaign to the email addresses given, and to nobody else. |
| `unschedule_campaign` (Unschedule a campaign) | changes | Takes a scheduled campaign off its schedule and makes it a draft again. |
| `unsubscribe_member` (Unsubscribe a person) | changes | Unsubscribes a person from an audience, so they get no more newsletters from it. |

**Privacy defaults** on this connector's connections

- personal: `email`, `emails`, `first_name`, `from_name`, `last_name`, `reply_to`, `sent_to`
- identifier: `audience_id`, `campaign_id`, `id`, `list_id`, `member_id`, `subscriber_hash`
- text: `reason`, `unsubscribe_reason`
- organisational: `abuse_reports`, `account`, `added`, `archive_url`, `archived`, `audience`, `audiences`, `campaign_count`, `campaign_title`, `campaign`, `campaigns`, `checked`, `cleaned_count`, `cleaned`, `click_rate`, `clicks_total`, `clicks`, `count`, `created`, `exact`, `found`, `hard_bounces`, `last_campaign_sent`, `last_changed`, `last_click`, `last_open`, `last_subscribed`, `member_count`, `members`, `more`, `name`, `next_offset`, `ok`, `open_rate`, `opens_total`, `opens`, `pending`, `plan`, `recipients`, `rows`, `scheduled`, `send_time`, `send_type`, `sent`, `soft_bounces`, `source`, `status`, `subject`, `subscribed_at`, `subscribers`, `tags`, `title`, `total`, `type`, `unique_clicks`, `unique_opens`, `unscheduled`, `unsubscribe_count`, `unsubscribed_at`, `unsubscribed_since_send`, `unsubscribed`, `updated`, `visibility`
- `email` hides behind a `email` placeholder
- `emails` hides behind a `email` placeholder
- `first_name` hides behind a `name` placeholder
- `from_name` hides behind a `name` placeholder
- `last_name` hides behind a `name` placeholder
- `reply_to` hides behind a `email` placeholder
- `sent_to` hides behind a `email` placeholder
- holds text people outside an AI session can write
- privacy control **Reasons for unsubscribing** (`reasons`): sets `reason`, `unsubscribe_reason` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Mailchimp API Marketing API 3.0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
