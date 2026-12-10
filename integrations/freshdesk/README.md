# Freshdesk

Find and read Freshdesk tickets, contacts and help articles, reply to customers and update tickets.

<!-- generated below: do not edit -->

<a id="freshdesk"></a>

## Reference

Find and read Freshdesk tickets, contacts and help articles, reply to customers and update tickets.

Key `freshdesk`, declarative module, version 1.2.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Freshdesk as the agent incentru should act as, or make an agent for it first.
2. Check the agent's role can view tickets, contacts and solution articles, and can add notes and replies and edit tickets if you use those actions.
3. Click your profile picture in the top right, choose Profile Settings and copy the API Key from the right-hand pane.
4. Paste your helpdesk address and the key here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Helpdesk address) | url | required | The address you open your Freshdesk helpdesk at. |
| `api_key` (API key) | string | required, secret | The key that lets incentru act as one Freshdesk agent. Take it from that agent's own profile. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_note` (Add a note to a ticket) | changes | Adds a note to a ticket. It is private, seen by agents only, unless you say otherwise. |
| `find_contacts` (Find contacts) | reads | Finds contacts by email, phone or mobile number, or by the start of a name. |
| `get_article` (Get an article) | reads | Reads a knowledge base article as text, in parts of up to 6000 characters. |
| `get_contact` (Get a contact) | reads | Reads one contact's details: names, emails, phones, job title and custom fields. |
| `get_ticket` (Get a ticket) | reads | Reads one ticket with its requester and a page of its conversation: replies and notes. |
| `list_tickets` (List tickets) | reads | Lists tickets, newest first by default, optionally narrowed by a filter, a requester, a company or a time. |
| `reply_to_ticket` (Reply to a ticket) | changes | Sends a reply on a ticket, which the requester receives by email. |
| `search_articles` (Search articles) | reads | Searches the knowledge base for articles; drafts are left out unless asked for. |
| `search_tickets` (Search tickets) | reads | Finds tickets with a Freshdesk search query, up to 10 pages of 30. |
| `update_ticket` (Update a ticket) | changes | Changes the status, priority, assigned agent or group of a ticket. |

**Privacy defaults** on this connector's connections

- personal: `custom_fields`, `email`, `from_email`, `job_title`, `language`, `mobile`, `name`, `other_emails`, `phone`, `requester_email`, `requester_mobile`, `requester_name`, `requester_phone`, `time_zone`, `to_emails`
- identifier: `article_id`, `author_id`, `category_id`, `company_id`, `contact_id`, `conversation_id`, `folder_id`, `group_id`, `note_id`, `reply_id`, `requester_id`, `responder_id`, `ticket_id`, `unique_external_id`
- text: `article_text`, `article_title`, `article_url`, `body`, `description`, `subject`, `tags`
- organisational: `due_by`, `found`, `incoming`, `more_conversations`, `more_parts`, `next_page`, `part`, `priority`, `private`, `sent`, `source`, `status`
- holds text people outside an AI session can write
- privacy control **Help articles** (`articles`): sets `article_title`, `article_text`, `article_url` to one of standin, summary, record, real; recommended: record
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description`, `body` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Freshdesk API REST v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
