# Zendesk

Zendesk tickets and users: create, read and update tickets, and find, create and suspend users.

<!-- generated below: do not edit -->

<a id="zendesk"></a>

## Reference

Zendesk tickets and users: create, read and update tickets, and find, create and suspend users.

Key `zendesk`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. Create an agent in Zendesk for incentru. Make it an administrator if it should create or suspend users; an agent is enough for tickets.
2. In the Admin Center, open Apps and integrations, APIs, Zendesk API and switch on token access.
3. Add an API token and copy it; it is shown once.
4. Give the account address, the agent's email address and the token in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Account address) | url | required | The address of your Zendesk account, without a path. |
| `email` (Email address) | string |  | The email address of the Zendesk user incentru acts as. |
| `api_token` (API token) | string | secret | An API token made in the Admin Center, under Apps and integrations, APIs, Zendesk API. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `create_ticket` (Create a ticket) | changes | Creates a ticket with a first comment, and optionally a requester, priority and tags. |
| `create_user` (Create a user) | changes | Creates a user, by default an end user. |
| `find_user` (Find users) | reads | Searches users by name or email. |
| `get_ticket` (Get a ticket) | reads | Reads one ticket with its requester and assignee. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so that they can no longer sign in. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_ticket` (Update a ticket) | changes | Adds a comment to a ticket, or changes its status or priority. |

**Privacy defaults** on this connector's connections

- personal: `assignee_email`, `assignee_name`, `email`, `name`, `requester_email`, `requester_name`
- identifier: `assignee_id`, `id`, `requester_id`, `ticket_id`, `user_id`
- text: `description`, `subject`, `tags`
- organisational: `found`, `priority`, `role`, `suspended`
- holds text people outside an AI session can write
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description` to one of standin, summary, record, real

## Tested with

- Zendesk API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
