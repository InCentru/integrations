# HubSpot

Look after your HubSpot contacts, companies and deals, move deals along, add notes and read form submissions.

## How to connect

Make a service key in HubSpot and paste it here. In HubSpot open Development → Keys → Service keys (on some accounts Settings → Integrations → Service keys), create a key, add the scopes the setup list below names, and copy the key. You need to be a Super admin, or have the developer tools permission, to make one. If you already have a private app, its access token works too.

Archiving a contact moves it to HubSpot's recycling bin, where it can be restored for 90 days.

## Live tests

The live scenarios run against a HubSpot test account (Development → Testing → Test accounts), not a portal with real customers. They add a contact named after the run, change it, add a note to it and archive it; they move one test deal to the second stage of the default deal pipeline and back, and add a note to it.

Make a deal in the default pipeline, in its first stage, and a service key in the test account. Put these in a file:

```
HUBSPOT_TOKEN=...
HUBSPOT_DEAL=1234567890
```

Then run:

```
incentru connector test --live --env-file <file> integrations/hubspot
```

<!-- generated below: do not edit -->

<a id="hubspot"></a>

## Reference

Look after your HubSpot contacts, companies and deals, move deals along, add notes and read form submissions.

Key `hubspot`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to HubSpot as a Super admin, or as a user allowed to use developer tools.
2. Open Development, then Keys → Service keys in the left menu (in some accounts: Settings → Integrations → Service keys), and click Create service key.
3. Type incentru as the name.
4. Click Add new scope and tick: crm.objects.contacts.read, crm.objects.contacts.write, crm.objects.companies.read, crm.objects.deals.read, crm.objects.deals.write, crm.objects.owners.read and forms. Click Update.
5. Click Create, then open the key, click Show and Copy, and paste it here. It starts with pat-.
6. Already have a private app's access token from Settings → Integrations → Private apps? It works too, if it has the same scopes.
7. To stop incentru, delete the key on the same page, or rotate it.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Service key) | string | required, secret | A service key made for incentru in your HubSpot account. It starts with pat- and lets incentru do only what the scopes you chose allow. The access token of a private app made earlier looks the same and works too. |
| `api_url` (HubSpot API address) | url | advanced | Leave as it is. HubSpot always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_note` (Add a note) | changes | Adds a note to a contact, a company or a deal, such as a summary of a call. Give exactly one of contact, company or deal. The note shows in the record's activity, dated now. |
| `archive_contact` (Archive a contact) | changes | Moves a contact to HubSpot's recycling bin, where it can be restored for 90 days. |
| `archive_note` (Delete a note) | changes | Deletes a note from HubSpot, by the id Add a note returned. The contact, company or deal it was on stays as it is. |
| `count_deals` (Count deals) | reads | Counts the deals created between two days, those won and lost in those days by their closing date, what the won ones are worth per currency, and the deals open now. The worth adds up the first 1000 won deals; an amount with a + is at least that much. |
| `create_contact` (Add a contact) | changes | Adds a contact. Give at least an email address or a name. Archive the contact undoes it. |
| `find_companies` (Find companies) | reads | Finds companies by exact website domain, by words in their name or domain, or by when they last changed, most recently changed first. |
| `find_contacts` (Find contacts) | reads | Finds contacts by exact email address, by words in their name, email, phone or company, or by when they last changed, most recently changed first. |
| `find_deals` (Find deals) | reads | Finds deals by stage, owner, closing date, company, contact, words in their name, or when they last changed, most recently changed first. not_changed_since and not_changed_days find deals nobody has touched for a while. closing_this_month finds those closing in the current month. With with_contacts, gives the email addresses of each deal's contacts (for the first 100 deals). |
| `get_company` (Look at a company) | reads | Shows one company with the ids of its contacts and deals. |
| `get_contact` (Look at a contact) | reads | Shows one contact, by id or email address, with the ids of their companies and deals. |
| `get_deal` (Look at a deal) | reads | Shows one deal with its stage, amount, closing date, owner, its contacts' names and email addresses, and its companies. |
| `list_form_submissions` (List form submissions) | reads | Lists what people sent through a form, newest first: when, from which page, their email address and every field they filled in. Without a form, reads the newest 50 of every form. |
| `list_forms` (List forms) | reads | Lists the forms made in HubSpot, with their ids for List form submissions. |
| `list_owners` (List owners) | reads | Lists the HubSpot users who can own contacts, companies and deals, with the owner ids the other actions use. |
| `list_pipelines` (List deal pipelines) | reads | Lists the deal pipelines and their stages in order, with each stage's id, win probability and whether it closes the deal. |
| `move_deal` (Move a deal to another stage) | changes | Moves a deal to another stage of its pipeline, given by the stage's name or id. The result says which stage it was in, to move it back. |
| `update_contact` (Change a contact's details) | changes | Changes a contact's email address, name, phone, company, job title or lifecycle stage. Give only what changes; clear empties a detail. |

**Privacy defaults** on this connector's connections

- personal: `company`, `contact_emails`, `email`, `first_name`, `job_title`, `last_name`, `name`, `page_url`, `phone`, `value`
- identifier: `company_id`, `company_ids`, `contact_id`, `contact_ids`, `deal_id`, `deal_ids`, `form_id`, `next`, `note_id`, `owner_id`, `pipeline_id`, `record_id`, `stage_id`, `user_id`
- organisational: `account`, `amount`, `archived`, `attached_to`, `before_stage_label`, `before_stage`, `checks`, `city`, `close_date`, `closed`, `closes`, `companies`, `company_name`, `contacts`, `count`, `country`, `created_count`, `created`, `currency`, `deal_name`, `deals`, `domain`, `employees`, `field`, `fields`, `form_name`, `forms`, `industry`, `key`, `label`, `lead_status`, `lifecycle_stage`, `lost_count`, `more`, `ok`, `open_count`, `owners`, `pipeline_label`, `pipeline`, `pipelines`, `probability`, `stage_label`, `stage`, `stages`, `submissions`, `submitted`, `title`, `total`, `type`, `updated`, `won_amount`, `won_count`, `won`
- `company` hides behind a `value` placeholder
- `contact_emails` hides behind a `email` placeholder
- `email` hides behind a `email` placeholder
- `first_name` hides behind a `name` placeholder
- `job_title` hides behind a `value` placeholder
- `last_name` hides behind a `name` placeholder
- `name` hides behind a `name` placeholder
- `phone` hides behind a `phone` placeholder
- holds text people outside an AI session can write
- privacy control **Form answers** (`form_answers`): sets `value` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- HubSpot API CRM v3, Marketing forms v3 and Form submissions v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
