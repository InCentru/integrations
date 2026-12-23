# ServiceNow

Open and update ServiceNow incidents, update records in bulk, see breached SLAs and survey answers, query any table and manage users.

<!-- generated below: do not edit -->

<a id="servicenow"></a>

## Reference

Open and update ServiceNow incidents, update records in bulk, see breached SLAs and survey answers, query any table and manage users.

Key `servicenow`, declarative module, version 1.11.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to ServiceNow as an administrator.
2. Open All → User Administration → Users and click New. Make a user for incentru with a user name and a password, and click Submit.
3. Give that user the roles it needs: access to read the tables you query (the test reads the User table), itil to create and update incidents, and user_admin to change users if you use the user actions.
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
| `breached_slas` (List breached SLAs) | reads | Lists the SLAs that are breached and still running, oldest deadline first, with the record they belong to, who it is assigned to, the deadline in UTC and how much of the SLA's time has been used, over 100 percent once breached. |
| `create_incident` (Create an incident) | changes | Opens a new incident. |
| `create_user` (Create a user) | changes | Creates an active user account. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user account and locks it out. An account that is already deactivated is left as it is. |
| `find_user` (Find a user) | reads | Finds a user by user name or email address. |
| `get_record` (Get a record) | reads | Reads one record of any table by its sys_id, with reference fields shown as readable values. |
| `query_table` (Query a table) | reads | Lists records of any table that match an encoded query, a page at a time, with values as people see them, or as stored. |
| `reactivate_user` (Reactivate a user) | changes | Turns a deactivated account back on and unlocks it, or leaves it locked out when locked_out is true. An account that is already active is left as it is. |
| `survey_results` (List survey answers) | reads | Lists answers to ServiceNow surveys, such as the customer satisfaction survey, newest first: the question, the answer and the record the survey was about. |
| `ticket_counts` (Count tickets) | reads | Counts the records of a table, incidents by default, opened in a period and resolved in the period, and the records still active now. |
| `update_incident` (Update an incident) | changes | Changes the state of an incident, adds a work note or a comment, or assigns it. |
| `update_records` (Update several records) | changes | Assigns up to 100 records of one table, such as incidents, problems or catalog tasks, to a person or group, or changes their state or priority, or adds a work note to each. Names are given as ServiceNow shows them, such as Beth Example or Service Desk. ServiceNow may work out an incident's priority from its impact and urgency instead, and resolving or closing may need close notes; the result shows the values each record ended with. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `email`, `first_name`, `last_name`, `record`, `records`, `title`
- identifier: `about`, `next_offset`, `number`, `sys_id`, `user_name`
- text: `answer`, `close_notes`, `comments`, `description`, `error`, `short_description`, `work_notes`
- organisational: `active`, `answers`, `assignment_group`, `changed`, `count`, `deadline`, `elapsed_percent`, `failed`, `found`, `more`, `opened`, `priority`, `question`, `sla`, `slas`, `solved`, `state`, `survey`, `table`, `taken`, `updated`, `value`, `waiting`, `was_locked_out`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`
- recommended for text fields: summary (Anyone can raise a ticket and tickets often name other people, so your AI gets a short summary written by a model you run, not the text.)

## Tested with

- ServiceNow API Table API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
