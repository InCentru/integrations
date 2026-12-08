# ServiceNow

ServiceNow incidents and users: create and update incidents, read and query any table, and manage user accounts.

<!-- generated below: do not edit -->

<a id="servicenow"></a>

## Reference

ServiceNow incidents and users: create and update incidents, read and query any table, and manage user accounts.

Key `servicenow`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. In ServiceNow, create a user for incentru, an integration account that signs in only through the API.
2. Give it the roles to read the tables you query, to create and update incidents (itil), and to change users (user_admin) if you use the user actions.
3. Give the instance address, the user name and the password in the connection.
4. To use OAuth instead of basic sign-in, register an OAuth application under System OAuth and add its client ID and secret.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Instance address) | url | required | The address of your ServiceNow instance, such as https://example.service-now.com. |
| `username` (Username) | string |  | The user name of the integration account incentru signs in as. |
| `password` (Password) | string | secret | The password of that account. |
| `client_id` (OAuth client ID) | string |  | Only when you sign in with OAuth: the client ID of an OAuth application registered in the instance, under System OAuth, Application Registry. |
| `client_secret` (OAuth client secret) | string | secret | The client secret of the same OAuth application. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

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

## Tested with

- ServiceNow API Table API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
