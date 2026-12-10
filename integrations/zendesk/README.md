# Zendesk

Create, read and update Zendesk tickets, and find, add and suspend users.

<!-- generated below: do not edit -->

<a id="zendesk"></a>

## Reference

Create, read and update Zendesk tickets, and find, add and suspend users.

Key `zendesk`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Zendesk as an administrator and open the Admin Center.
2. Make a user for incentru. It needs to be an administrator if it should create or suspend users; an agent is enough for tickets.
3. Open Apps and integrations → APIs → API configuration, tick Allow API token access and click Save.
4. Open Apps and integrations → APIs → API tokens, click Add API token, give it a description and click Save. Copy the token: it is shown only once.
5. Paste your account address, the user's email address and the token here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Account address) | url | required | The address of your Zendesk account, with no path after it. |
| `email` (Email address) | string |  | The email address that user signs in to Zendesk with. Tickets and changes are made as this user. |
| `api_token` (API token) | string | secret | A token Zendesk makes for incentru, used with the email address in place of a password. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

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
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Zendesk API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
