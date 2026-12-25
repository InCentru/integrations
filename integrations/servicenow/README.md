# ServiceNow

Open and update ServiceNow incidents, update records in bulk, see breached SLAs and survey answers, query any table and manage users.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is in.
A group gives administrator rights when it, or one of up to three groups above it, has a role with admin in its name or a role that contains
one, or when its own name says so. Those are added only when you tick them.

The account needs user_admin, and read access to the tables sys_group_has_role and sys_user_role_contains. Without them ServiceNow is left
out of this task. Groups that LDAP fills are left to LDAP. A group with more than 10,000 people is left out, because incentru could not
read everyone in it.

<!-- generated below: do not edit -->

<a id="servicenow"></a>

## Reference

Open and update ServiceNow incidents, update records in bulk, see breached SLAs and survey answers, query any table and manage users.

Key `servicenow`, declarative module, version 1.15.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to ServiceNow as an administrator.
2. Open All → User Administration → Users and click New. Make a user for incentru with a user name and a password, and click Submit.
3. Give that user the roles it needs: access to read the tables you query (the test reads the User table), itil to create and update incidents, and user_admin to change users if you use the user actions. To give someone the groups of a colleague, it also has to read the tables sys_group_has_role and sys_user_role_contains, which say which groups give administrator rights.
4. Paste your instance address, the user name and the password here.
5. To sign in with OAuth instead, open All → System OAuth → Application Registry, click New, choose Create an OAuth API endpoint for external clients, give it a name and click Submit. Paste its client ID and client secret here as well.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Instance address) | url | required | The address of your ServiceNow instance, as you open it in a browser. |
| `username` (User name) | string |  | The user name of the account incentru signs in as. Use a separate account made for this, not a person's own. |
| `password` (Password) | string | secret | The password of that account. Leave empty if you sign in with OAuth. |
| `client_id` (OAuth client ID) | string |  | Only to sign in with OAuth: the client ID of the OAuth application you registered in your instance. |
| `client_secret` (OAuth client secret) | string | secret | The client secret of the same OAuth application. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_group` (Add a user to a group) | changes | Adds a user to a group. Nothing changes if they are already in it. |
| `breached_slas` (List breached SLAs) | reads | Lists breached SLAs still running, oldest deadline first, with record, assignee, deadline (UTC) and percent of SLA time used (over 100). |
| `create_incident` (Create an incident) | changes | Opens a new incident. |
| `create_user` (Create a user) | changes | Creates an active user account. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user account and locks it out. An account that is already deactivated is left as it is. |
| `find_user` (Find a user) | reads | Finds a user by user name or email address. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user is in a group, with the names of both. |
| `get_record` (Get a record) | reads | Reads one record of any table by its record ID, with reference fields shown as readable values. |
| `list_groups` (List groups) | reads | Lists the active groups, a page at a time. It can also say who is in each group and whether the group gives administrator rights. |
| `list_user_groups` (List a user's groups) | reads | Lists the active groups a user is in, and whether each gives administrator rights: by its name, or because it, or a group above it, has a role with admin in its name or a role that contains one. |
| `query_table` (Query a table) | reads | Lists records of any table that match an encoded query, a page at a time, with values as people see them, or as stored. |
| `reactivate_user` (Reactivate a user) | changes | Turns a deactivated account back on and unlocks it, unless you choose to keep it locked out. An account already active is left as it is. |
| `remove_from_group` (Remove a user from a group) | changes | Removes a user from a group. Nothing changes if they are not in it. |
| `survey_results` (List survey answers) | reads | Lists survey answers, such as customer satisfaction, newest first: the question, the answer and the record the survey was about. |
| `ticket_counts` (Count tickets) | reads | Counts the records of a table, incidents by default, opened in a period and resolved in the period, and the records still active now. |
| `update_incident` (Update an incident) | changes | Changes the state of an incident, adds a work note or a comment, or assigns it. |
| `update_records` (Update several records) | changes | Updates up to 100 records of one table, by display names. Priority may follow impact and urgency, resolving may need close notes; check the results. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `email`, `first_name`, `last_name`, `name`, `record`, `records`, `title`
- identifier: `about`, `group_id`, `id`, `login`, `next_offset`, `number`, `sys_id`, `user_name`, `user`
- text: `answer`, `close_notes`, `comments`, `description`, `error`, `short_description`, `work_notes`
- organisational: `active`, `added`, `admin`, `answers`, `assignment_group`, `changed`, `count`, `deadline`, `elapsed_percent`, `failed`, `found`, `group`, `member`, `members_cut`, `more`, `opened`, `priority`, `question`, `removed`, `sla`, `slas`, `solved`, `state`, `survey`, `synced`, `table`, `taken`, `updated`, `value`, `waiting`, `was_locked_out`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`
- recommended for text fields: summary (Anyone can raise a ticket and tickets often name other people, so your AI gets a short summary written by a model you run, not the text.)

## Tested with

- ServiceNow API Table API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
