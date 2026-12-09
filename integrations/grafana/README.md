# Grafana

People and teams in Grafana: find and create users, set roles, disable or remove them, and manage team membership.

<!-- generated below: do not edit -->

<a id="grafana"></a>

## Reference

People and teams in Grafana: find and create users, set roles, disable or remove them, and manage team membership.

Key `grafana`, declarative module, version 1.1.1, published by incentru. Capabilities: test.

**Setup**

1. In Grafana create a service account for incentru with the Admin role in the organisation, and add a token to it.
2. Creating, disabling and enabling users uses the server admin API, which a service account token cannot reach: for those actions use the username and password of a server admin instead.
3. Give the server address and the token, or the admin username and password, in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Grafana server, without /api. |
| `token` (Service account token) | string | secret | A token of a Grafana service account with the Admin role, made under Administration, Users and access, Service accounts. Used when set. |
| `username` (Admin username) | string |  | Only when no token is given: the username of a Grafana server admin. |
| `password` (Admin password) | string | secret | Only when no token is given: the password of that admin. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Turn off only for a test server with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add a person to a team) | changes | Adds a person to a team. Nothing changes if they are already in it. |
| `create_user` (Create a person) | changes | Creates a user, and sets the role in the organisation when one is given. |
| `delete_user` (Delete a person) | changes | Deletes a user from Grafana, with their memberships in every organisation and team. |
| `disable_user` (Disable a person) | changes | Disables a user so they cannot sign in. |
| `enable_user` (Enable a person) | changes | Enables a disabled user. |
| `find_user` (Find a person) | reads | Finds the person in the organisation whose login or email is the one given. |
| `list_teams` (List teams) | reads | Lists the teams in the organisation, a page at a time. |
| `list_users` (List people) | reads | Lists the people in the organisation, a page at a time. |
| `remove_from_org` (Remove a person from the organisation) | changes | Removes a person from the organisation. Grafana deletes a user who belongs to no other organisation. For someone who is not a member, nothing changes and removed is false. |
| `remove_from_team` (Remove a person from a team) | changes | Removes a person from a team. Nothing changes if they are not in it. |
| `set_role` (Set a role) | changes | Sets a person's role in the organisation. |

**Privacy defaults** on this connector's connections

- personal: `email`, `name`, `team`
- identifier: `id`, `login`, `user_id`
- organisational: `added`, `deleted`, `found`, `member_count`, `next_page`, `removed`, `role`

## Tested with

- Grafana 13.4.0, live
- Grafana 12.4.17, live

The compatibility report of each release lists the results with their dates.
