# Freshdesk

Find and read Freshdesk tickets, contacts and help articles, reply to customers, update tickets in bulk and see overdue tickets and ratings.

<!-- generated below: do not edit -->

<a id="freshdesk"></a>

## Reference

Find and read Freshdesk tickets, contacts and help articles, reply to customers, update tickets in bulk and see overdue tickets and ratings.

Key `freshdesk`, declarative module, version 1.18.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Freshdesk as the agent incentru should act as, or make an agent for it first. Its role must let it view tickets, contacts and solution articles, and edit tickets and add notes and replies if you want those changes.
2. Click your profile picture in the top right, choose Profile Settings, then View API Key in the right-hand pane. Solve the captcha and copy the key.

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
| `agent_tickets` (Find an agent's unsolved tickets) | reads | Finds the tickets assigned to an agent that are open, pending or waiting for someone, up to 100, and says how many there are in all. Tickets with a status of your own are not included. |
| `find_contacts` (Find contacts) | reads | Finds contacts by email, phone or mobile number, or by the start of a name. |
| `get_article` (Get an article) | reads | Reads a knowledge base article as text, in parts of up to 6000 characters. |
| `get_contact` (Get a contact) | reads | Reads one contact's details: names, emails, phones, job title and custom fields. |
| `get_job` (Check a background job) | reads | Says whether a job Freshdesk runs in the background, such as updating several tickets, is done, and which tickets failed. |
| `get_ticket` (Get a ticket) | reads | Reads one ticket with its requester and a page of its conversation: replies and notes. |
| `hand_over_tickets` (Hand an agent's tickets to another) | changes | Assigns up to 100 tickets of one agent to another, in the background: see “Check a background job”. |
| `list_agents` (List agents) | reads | Lists the helpdesk's agents with their id, email and whether they are available, to assign tickets to. |
| `list_articles` (List all articles) | reads | Lists every article of the knowledge base, going through each category and folder, with its status and when it was last updated. |
| `list_contacts` (List contacts) | reads | Lists the contacts of the helpdesk, a page at a time, with their email address and job title. |
| `list_groups` (List groups) | reads | Lists the agent groups tickets can be assigned to. |
| `list_people` (List contacts and agents) | reads | Lists the contacts of the helpdesk, a page at a time, and on the first page its agents too. Agents are left out when the key may not list them. |
| `list_tickets` (List tickets) | reads | Lists tickets, newest first by default, optionally narrowed by a filter, a requester, a company or a time. |
| `oldest_open_tickets` (List the oldest open tickets) | reads | Lists the oldest open and pending tickets by opening date, or only those no agent has yet. Reads and sorts at most 300. |
| `overdue_tickets` (List overdue tickets) | reads | Lists open and pending tickets due on or before a day; give today for overdue and due today. Search finds at most 300. |
| `reply_to_ticket` (Reply to a ticket) | changes | Sends a reply on a ticket, which the requester receives by email. |
| `satisfaction_ratings` (List satisfaction ratings) | reads | Lists the satisfaction survey answers customers gave, with their feedback. Needs a Freshdesk plan with satisfaction surveys. |
| `search_articles` (Search articles) | reads | Searches the knowledge base for articles; drafts are left out unless asked for. |
| `search_tickets` (Search tickets) | reads | Finds tickets with a Freshdesk search query, up to 10 pages of 30. |
| `ticket_counts` (Count tickets) | reads | Counts tickets opened in a period, those resolved or closed and last changed in it (a later change counts them later), and those open or pending now. |
| `update_ticket` (Update a ticket) | changes | Changes the status, priority, assigned agent or group of a ticket. |
| `update_tickets` (Update several tickets) | changes | Assigns or changes up to 100 tickets at once, in the background: see “Check a background job”. Requesters may get email about a status change. |

**Privacy defaults** on this connector's connections

- personal: `custom_fields`, `email`, `from_email`, `job_title`, `language`, `mobile`, `name`, `other_emails`, `phone`, `requester_email`, `requester_mobile`, `requester_name`, `requester_phone`, `responder_name`, `time_zone`, `to_emails`, `with_agent_email`, `with_agent_name`
- identifier: `agent_id`, `agent_ids`, `article_id`, `author_id`, `category_id`, `company_id`, `contact_id`, `conversation_id`, `folder_id`, `group_id`, `group_ids`, `job_id`, `note_id`, `person_id`, `rating_id`, `reply_id`, `requester_id`, `responder_id`, `ticket_id`, `to_agent`, `unique_external_id`
- text: `article_text`, `article_title`, `article_url`, `body`, `description`, `feedback`, `message`, `subject`, `tags`
- organisational: `agents_hidden`, `agents`, `available`, `count`, `created_at`, `due_by`, `failed`, `first_response_due_by`, `found`, `group_name`, `group`, `groups`, `happy`, `incoming`, `last_sign_in`, `more_conversations`, `more_parts`, `more`, `next_page`, `occasional`, `opened`, `part`, `priority`, `private`, `progress`, `rating`, `ratings`, `role`, `sent`, `solved`, `source`, `status`, `tickets`, `total`, `unhappy`, `updated_at`, `waiting`, `with_group_name`
- holds text people outside an AI session can write
- privacy control **Help articles** (`articles`): sets `article_title`, `article_text`, `article_url` to one of standin, summary, record, real; recommended: record
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description`, `body` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Freshdesk API REST v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
