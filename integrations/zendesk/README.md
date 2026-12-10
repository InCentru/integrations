# Zendesk

Create, read and update Zendesk tickets, and find, add and suspend users.

<!-- generated below: do not edit -->

<a id="zendesk"></a>

## Reference

Create, read and update Zendesk tickets, and find, add and suspend users.

Key `zendesk`, declarative module, version 1.4.1, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Zendesk as the administrator incentru should act as, and open the Admin Center. Tickets and changes are made as this administrator: to tell incentru's changes apart from your own, first make an administrator user for incentru and sign in as that user.
2. Open Apps and integrations → APIs → OAuth clients and click Add OAuth client.
3. Give it a name such as incentru and set Client kind to Confidential. If Zendesk asks for a Redirect URL, enter your account address: incentru does not use it. Leave Scopes empty.
4. Click Save, copy the Secret (Zendesk shows it in full only once), then click Save again.
5. Paste your account address, the client's Identifier and its Secret here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Account address) | url | required | The address of your Zendesk account, with no path after it. |
| `client_id` (OAuth client identifier) | string |  | The Identifier of the OAuth client you add in Zendesk for incentru. |
| `client_secret` (OAuth client secret) | string | secret | The Secret Zendesk shows once when you save the OAuth client. |
| `email` (Email address) | string | advanced | Only for a connection made with an API token, which Zendesk stops accepting on 30 April 2027: the email address of the user the token belongs to. |
| `api_token` (API token) | string | secret, advanced | Only for a connection made with an API token, which Zendesk stops accepting on 30 April 2027: the token, used with the email address in place of a password. |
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
