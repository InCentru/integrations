# Zendesk

Search, assign, tag, merge and close Zendesk tickets, apply macros, read ratings and help articles, and manage users.

## Someone changes team

Pick the agent and a colleague from their new team. They join the groups the colleague is in, then leave the ones the colleague is not in:
an agent has to be in at least one group. When a group can't be added, they stay in the old ones. Zendesk doesn't mark groups for
administrators, so incentru goes by the group's name. When the colleague is a customer, nothing changes.

When an agent leaves a group, Zendesk unassigns the unsolved tickets they have in it. Undoing puts the agent back in the group, but the
tickets stay unassigned. Hand them over first if someone should keep them.

Zendesk gives the members of one group at a time, so with more than 500 groups Zendesk is left out of this task.

<!-- generated below: do not edit -->

<a id="zendesk"></a>

## Reference

Search, assign, tag, merge and close Zendesk tickets, apply macros, read ratings and help articles, and manage users.

Key `zendesk`, declarative module, version 1.21.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Zendesk as the administrator incentru should act as. Tickets and changes are made as this administrator, so an administrator made for incentru keeps them apart from yours.
2. In the Admin Center, open Apps and integrations → APIs → OAuth clients and click Add OAuth client. Type incentru as the name, set Client kind to Confidential and leave Scopes empty. If Zendesk asks for a Redirect URL, enter your account address: incentru does not use it.
3. Click Save, copy the Secret (Zendesk shows it in full only once), then click Save again. Paste it here with the client's Identifier.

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
| `add_to_group` (Add an agent to a group) | changes | Adds an agent to a group. Nothing changes if they are already in it. |
| `apply_macro` (Apply a macro to a ticket) | changes | Applies a macro to a ticket and saves its changes and any reply it adds. A public reply is emailed to the requester. |
| `archive_article` (Archive a help article) | changes | Archives a help center article: it leaves the help center but stays in Guide's archive, where it can be restored. |
| `assign_tickets` (Assign tickets) | changes | Assigns up to 100 tickets to an agent (by email), a group (by name) or both, in the background: see “Check a background job”. |
| `close_solved_tickets` (Close solved tickets) | changes | Closes up to 100 solved tickets for good; others are skipped and listed. No reopening: a reply makes a new ticket. See “Check a background job”. |
| `create_ticket` (Create a ticket) | changes | Creates a ticket with a first comment, and optionally a requester, priority and tags. |
| `create_user` (Create a user) | changes | Creates a user, by default an end user. |
| `delete_user` (Delete a user) | changes | Deletes a user. This cannot be undone. |
| `find_user` (Find users) | reads | Searches users by name or email. |
| `get_article` (Read a help article) | reads | Gives one help center article with its text. |
| `get_group_member` (See if someone is in a group) | reads | Says whether an agent is in a group, with the names of both. |
| `get_job` (Check a background job) | reads | Says whether a job Zendesk runs in the background, such as assigning, tagging or merging tickets, is done, and which tickets failed. |
| `get_ticket` (Get a ticket) | reads | Reads one ticket with its requester and assignee. |
| `list_articles` (List all help articles) | reads | Lists the help center articles, with whether each is a draft and when it last changed. Long lists come in pages. |
| `list_group_members` (List a group's members) | reads | Lists the agents in a group, with their role. Long lists come in pages. |
| `list_groups` (List groups) | reads | Lists the agent groups tickets can be assigned to. |
| `list_macros` (List macros) | reads | Lists the active macros: saved sets of changes and replies agents apply to tickets. |
| `list_tickets` (List all tickets) | reads | Lists tickets, oldest first, with the status, priority, requester and assignee of each. Long lists come in pages. |
| `list_user_groups` (List an agent's groups) | reads | Lists the groups an agent is in. |
| `list_users` (List all users) | reads | Lists agents and customers, with their role and whether they are suspended. Long lists come in pages. |
| `list_views` (List views) | reads | Lists the active ticket views the connection's account can see, such as Your unsolved tickets. |
| `merge_tickets` (Merge tickets) | changes | Merges up to 5 tickets into another: their comments go to it as a private note and they close. Can't be undone. See “Check a background job”. |
| `remove_from_group` (Remove an agent from a group) | changes | Takes an agent out of a group. Zendesk unassigns the unsolved tickets they have in it. Nothing changes if they are not in it. |
| `satisfaction_ratings` (List satisfaction ratings) | reads | Lists requesters' ratings of solved tickets, newest first, with comment and reason. Needs satisfaction ratings turned on in Zendesk. |
| `search_articles` (Search help articles) | reads | Finds help center articles by words in their title or text. |
| `search_tickets` (Search tickets) | reads | Finds tickets by status, assignee, group, tag, time since the last change or text. At most 1000; changes from the last few minutes may be missing. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so that they can no longer sign in. |
| `tag_tickets` (Tag tickets) | changes | Adds tags to up to 100 tickets, keeping their other tags. Runs in the background: see “Check a background job”. |
| `ticket_counts` (Count tickets) | reads | Counts tickets opened and solved in a period and those unsolved now. Search may miss changes from the last few minutes. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `untag_tickets` (Remove tags from tickets) | changes | Removes tags from up to 100 tickets, keeping their other tags. Runs in the background: see “Check a background job”. |
| `update_ticket` (Update a ticket) | changes | Adds a comment to a ticket, or changes its status or priority. |
| `view_tickets` (List a view's tickets) | reads | Lists the tickets in a view, in the view's order. |

**Privacy defaults** on this connector's connections

- personal: `assignee_email`, `assignee_name`, `email`, `name`, `requester_email`, `requester_name`
- identifier: `assignee_id`, `author_id`, `closing`, `id`, `job_id`, `requester_id`, `ticket_id`, `user_id`
- text: `body`, `changes`, `comment`, `description`, `error`, `message`, `reason`, `snippet`, `subject`, `tags`, `title`
- organisational: `added`, `archived`, `article_id`, `bad`, `changed`, `default`, `deleted`, `draft`, `found`, `good`, `group_id`, `group`, `last_active`, `link`, `locale`, `macro_id`, `member`, `more`, `next_after`, `opened`, `priority`, `progress`, `rating_id`, `removed`, `replied`, `results`, `role`, `score`, `section_id`, `skipped`, `solved`, `status`, `suspended`, `two_step`, `type`, `view_id`, `waiting`, `was_default`
- holds text people outside an AI session can write
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Zendesk API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
