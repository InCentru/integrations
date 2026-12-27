# Zammad

Work on your Zammad tickets: find who waits, answer, assign, hand over and close them, and manage customers and agents.

## Someone is joining

The new account gets the colleague's roles, except those that give administrator rights, and the same access (full, or only read,
create, change or overview) to the same groups. A role gives administrator rights when it has the permission `admin` or one that
starts with `admin.`; such roles are given only when you tick that step. When the colleague
has no other role, the new person is an agent. Without a colleague the new person is a customer.

It needs a token with `admin.user`. People sign in with their email address. Undoing it turns the account off; Zammad keeps it,
so the address stays in use.

## Someone changes team

Pick the agent and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is in,
with the same access, such as read only. In the groups both are in, their access stays as it is, and so do their roles. Groups for
administrators are given only when you tick that step.

<!-- generated below: do not edit -->

<a id="zammad"></a>

## Reference

Work on your Zammad tickets: find who waits, answer, assign, hand over and close them, and manage customers and agents.

Key `zammad`, declarative module, version 1.6.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Zammad as the agent incentru works as. It sees the tickets of the groups that agent may see.
2. Click your avatar at the bottom left, choose Profile and then Token Access, and click Add a Personal Access Token.
3. Type incentru as the name and tick ticket.agent. To add agents, turn agent accounts off or change their groups, sign in as an administrator and tick admin.user too. To delete logged time, tick admin.time_accounting.
4. Copy the token straight away, because Zammad shows it only once. Paste it here with the address of your Zammad.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Zammad at. |
| `token` (Access token) | string | required, secret | A personal access token of a Zammad agent. incentru sees and changes only what that agent may. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_note` (Add a note) | changes | Writes a note on a ticket that only agents see, or that the customer may see too. A note is not emailed. |
| `add_role` (Give a person a role) | changes | Gives a person a role besides the ones they have. Nothing changes when they have it already. Needs a token with the admin.user permission. |
| `add_to_group` (Add an agent to a group) | changes | Sets what an agent may do with the tickets of a group: everything, unless an access is given. The token needs the admin.user permission. |
| `assign_ticket` (Give a ticket to an agent) | changes | Makes an agent the owner of a ticket, in place of the one it has. |
| `close_ticket` (Close a ticket) | changes | Closes a ticket, with a note only agents see when one is given. A ticket that is already closed only gets the note. |
| `create_person` (Create a person) | changes | Adds a customer or an agent to Zammad. An agent needs a token with the admin.user permission. Nobody is emailed. |
| `create_ticket` (Create a ticket) | changes | Creates a ticket with a first note only agents see, so no automatic email goes out. An email address Zammad doesn't know becomes a new customer. |
| `delete_note` (Delete a note) | changes | Deletes a note this account wrote in the last ten minutes. Zammad keeps older notes, and emails. |
| `delete_time` (Delete logged time) | changes | Deletes one entry of time logged on a ticket. It needs the admin.time_accounting permission. |
| `find_person` (Find a person) | reads | Finds a person by login, email address or number. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a person is in a group, what they may do with its tickets, and the names of both. |
| `get_ticket` (Read a ticket) | reads | Shows one ticket with everything written on it, in order, and its tags. |
| `hand_over_tickets` (Hand over tickets) | changes | Gives one agent's tickets to another: those chosen, or up to 500 open ones. Lists those kept for lack of group access, and counts the open ones left. |
| `list_groups` (List groups) | reads | Lists the groups tickets belong to, with the agents in each. |
| `list_organisations` (List organisations) | reads | Lists the organisations customers belong to. |
| `list_people` (List people) | reads | Lists people in Zammad: everyone, or only customers, agents or administrators, with their roles, groups and last sign-in. |
| `list_roles` (List roles) | reads | Lists the roles a person can have, and which of them give administrator rights or let someone work on tickets. Needs a token with the admin.user or admin.role permission. |
| `list_ticket_tags` (List ticket tags) | reads | Lists the tags tickets can have, or those that contain a text. |
| `list_tickets` (List tickets) | reads | Lists tickets, last changed first, filtered by state, owner, customer, group, text or dates. With waiting hours, the longest waiting come first. |
| `log_time` (Log time on a ticket) | changes | Adds the time spent on a ticket, in the unit your Zammad counts in, usually minutes. Time accounting must be on in Zammad. |
| `merge_tickets` (Merge two tickets) | changes | Moves everything on one ticket to another and closes the first as merged. It can't be undone. |
| `move_ticket` (Move a ticket to a group) | changes | Moves a ticket to another group. When its owner has no access to that group, Zammad leaves it without an owner. |
| `remove_from_group` (Remove an agent from a group) | changes | Takes away the access an agent has to the tickets of a group, or all but the access to keep. The token needs the admin.user permission. |
| `remove_role` (Take a role from a person) | changes | Takes one role from a person and leaves the others. Nothing changes when they do not have it. Needs a token with the admin.user permission. |
| `reopen_ticket` (Reopen a ticket) | changes | Opens a closed ticket again. |
| `reply_to_customer` (Reply to the customer) | changes | Emails an answer to the customer of a ticket, from the group's address. It can't be taken back. |
| `restore_ticket` (Put a ticket back) | changes | Gives a ticket the owner, group, state and priority it had before a change. |
| `search_answers` (Search the knowledge base) | reads | Finds answers in the knowledge base of Zammad by words in them. |
| `set_ticket` (Change a ticket) | changes | Changes the state or priority of a ticket, or makes it wait until a time. |
| `tag_ticket` (Tag a ticket) | changes | Puts a tag on a ticket. |
| `ticket_counts` (Count tickets) | reads | Counts tickets created and closed in a period, in all and by group, those open and unowned now, and the median first-answer wait of up to 500 new ones. |
| `turn_off_person` (Turn an account off) | changes | Stops a person from signing in to Zammad. Their tickets stay as they are. For an agent, the token needs the admin.user permission. |
| `turn_on_person` (Turn an account on) | changes | Lets a person sign in to Zammad again. |
| `untag_ticket` (Take a tag off a ticket) | changes | Takes a tag off a ticket. |

**Privacy defaults** on this connector's connections

- personal: `author`, `customer`, `email`, `last_sign_in`, `members`, `name`, `owner`, `to`
- identifier: `entry_id`, `group_id`, `into_ticket_id`, `link`, `login`, `message_id`, `number`, `organisation_id`, `person_id`, `refused_ids`, `role_id`, `ticket_id`, `ticket_ids`
- text: `excerpt`, `subject`, `text`
- organisational: `access_before`, `access`, `active`, `admin`, `agent`, `answer`, `attachments`, `by_group`, `changed`, `closed`, `count`, `created`, `date`, `deleted`, `first_answer_hours`, `found`, `from_customer`, `group_access`, `group`, `groups`, `how`, `internal`, `last_from_agent`, `last_from_customer`, `left`, `member`, `merged`, `more`, `next_page`, `open_now`, `open`, `organisation`, `organisations`, `pending_until`, `priority`, `role`, `roles`, `sent`, `state`, `tag`, `tags`, `time`, `unassigned_now`, `updated`, `waiting`
- holds text people outside an AI session can write
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `text` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Zammad 7.3.1, live
- Zammad 7.2.4, live
- Zammad API REST API v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
