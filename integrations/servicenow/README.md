# ServiceNow

Open and update ServiceNow incidents, look up records in any table, and manage user accounts.

<!-- generated below: do not edit -->

<a id="servicenow"></a>

## Reference

Open and update ServiceNow incidents, look up records in any table, and manage user accounts.

Key `servicenow`, declarative module, version 1.2.0, published by incentru. Capabilities: test.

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
| `create_incident` (Create an incident) | changes | Opens a new incident. |
| `create_user` (Create a user) | changes | Creates an active user account. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user account and locks it out. |
| `find_user` (Find a user) | reads | Finds a user by user name or email address. |
| `get_record` (Get a record) | reads | Reads one record of any table by its sys_id, with reference fields shown as readable values. |
| `query_table` (Query a table) | reads | Lists records of any table that match an encoded query, a page at a time. |
| `update_incident` (Update an incident) | changes | Changes the state of an incident, adds a work note or a comment, or assigns it. |

**Privacy defaults** on this connector's connections

- personal: `email`, `first_name`, `last_name`, `record`, `records`, `title`
- identifier: `next_offset`, `number`, `sys_id`, `user_name`
- text: `close_notes`, `comments`, `description`, `short_description`, `work_notes`
- organisational: `found`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`
- recommended for text fields: summary (Anyone can raise a ticket and tickets often name other people, so your AI gets a short summary written by a model you run, not the text.)

## Tested with

- ServiceNow API Table API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
