# Zendesk

Search, assign, tag, merge and close Zendesk tickets, apply macros, read ratings and help articles, and manage users.

<!-- generated below: do not edit -->

<a id="zendesk"></a>

## Reference

Search, assign, tag, merge and close Zendesk tickets, apply macros, read ratings and help articles, and manage users.

Key `zendesk`, declarative module, version 1.11.0, published by incentru. Capabilities: test.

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
| `apply_macro` (Apply a macro to a ticket) | changes | Applies a macro to a ticket and saves the result: its changes to the ticket and any reply it adds. A public reply is emailed to the requester. |
| `archive_article` (Archive a help article) | changes | Archives a help center article: it leaves the help center but stays in Guide's archive, where it can be restored. |
| `assign_tickets` (Assign tickets) | changes | Assigns up to 100 tickets to an agent, by email, or to a group, by name, or both. Zendesk does it in the background: the result is a job; Check a background job says when it is done. |
| `close_solved_tickets` (Close solved tickets) | changes | Closes up to 100 solved tickets for good; tickets in another status are skipped and listed. A closed ticket can't be reopened: a requester's reply makes a new ticket. The result is a job; Check a background job says when it is done. |
| `create_ticket` (Create a ticket) | changes | Creates a ticket with a first comment, and optionally a requester, priority and tags. |
| `create_user` (Create a user) | changes | Creates a user, by default an end user. |
| `find_user` (Find users) | reads | Searches users by name or email. |
| `get_article` (Read a help article) | reads | Gives one help center article with its text. |
| `get_job` (Check a background job) | reads | Says whether a job Zendesk runs in the background, such as assigning, tagging or merging tickets, is done, and which tickets failed. |
| `get_ticket` (Get a ticket) | reads | Reads one ticket with its requester and assignee. |
| `list_articles` (List all help articles) | reads | Lists the help center articles one page at a time, with whether each is a draft and when it last changed. Use next_after to continue. |
| `list_groups` (List groups) | reads | Lists the agent groups tickets can be assigned to. |
| `list_macros` (List macros) | reads | Lists the active macros: saved sets of changes and replies agents apply to tickets. |
| `list_tickets` (List all tickets) | reads | Lists tickets one page at a time, oldest first, with the status, priority, requester and assignee of each. Use next_after to continue. |
| `list_users` (List all users) | reads | Lists the people in the account, agents and customers, one page at a time, with their role and whether they are suspended. Use next_after to continue. |
| `list_views` (List views) | reads | Lists the active ticket views the connection's account can see, such as Your unsolved tickets. |
| `merge_tickets` (Merge tickets) | changes | Merges up to 5 tickets into another ticket: their comments are copied to it as a private note and they are closed. Merging can't be undone. The result is a job; Check a background job says when it is done. |
| `satisfaction_ratings` (List satisfaction ratings) | reads | Lists the ratings requesters gave solved tickets, newest first, with their comment and reason. Needs customer satisfaction turned on in Zendesk. |
| `search_articles` (Search help articles) | reads | Finds help center articles by words in their title or text. |
| `search_tickets` (Search tickets) | reads | Finds tickets by status, assignee, group, tag, how long since they changed, or a search text, newest change first or oldest first. Zendesk search finds at most 1000 tickets and may miss tickets changed in the last few minutes. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so that they can no longer sign in. |
| `tag_tickets` (Tag tickets) | changes | Adds tags to up to 100 tickets, keeping their other tags. The result is a job; Check a background job says when it is done. |
| `ticket_counts` (Count tickets) | reads | Counts the tickets opened and the tickets solved in a period, and the tickets not yet solved now. Zendesk search may miss tickets changed in the last few minutes. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `untag_tickets` (Remove tags from tickets) | changes | Removes tags from up to 100 tickets, keeping their other tags. The result is a job; Check a background job says when it is done. |
| `update_ticket` (Update a ticket) | changes | Adds a comment to a ticket, or changes its status or priority. |
| `view_tickets` (List a view's tickets) | reads | Lists the tickets in a view, in the view's order. |

**Privacy defaults** on this connector's connections

- personal: `assignee_email`, `assignee_name`, `email`, `name`, `requester_email`, `requester_name`
- identifier: `assignee_id`, `author_id`, `closing`, `id`, `job_id`, `requester_id`, `ticket_id`, `user_id`
- text: `body`, `changes`, `comment`, `description`, `error`, `message`, `reason`, `snippet`, `subject`, `tags`, `title`
- organisational: `archived`, `article_id`, `bad`, `draft`, `found`, `good`, `group_id`, `group`, `last_active`, `link`, `locale`, `macro_id`, `more`, `next_after`, `opened`, `priority`, `progress`, `rating_id`, `replied`, `results`, `role`, `score`, `section_id`, `skipped`, `solved`, `status`, `suspended`, `type`, `view_id`, `waiting`
- holds text people outside an AI session can write
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Zendesk API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
