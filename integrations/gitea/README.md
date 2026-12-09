# Gitea

Gitea users, organisation members and teams, and issues: find, create and suspend users, manage teams, open issues.

<!-- generated below: do not edit -->

<a id="gitea"></a>

## Reference

Gitea users, organisation members and teams, and issues: find, create and suspend users, manage teams, open issues.

Key `gitea`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. Create a Gitea user for incentru. Make it a site administrator if it should create, suspend or delete users; otherwise an owner of the organisation is enough for teams.
2. Signed in as that user, open Settings, Applications and generate a token.
3. Give the token the scopes for what the actions do: users and organisations for management, issues for opening issues.
4. Give the server address and the token in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Gitea server, without /api/v1. |
| `token` (Access token) | string | required, secret | An access token of the Gitea user incentru acts as, made under Settings, Applications. |
| `organisation` (Default organisation) | string |  | The organisation used by the team and member actions when none is given. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Check the server certificate. Leave on unless the server uses a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, when the server certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add a user to a team) | changes | Adds a user to a team of an organisation. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `create_user` (Create a user) | changes | Creates a user. Needs a token of a site administrator. |
| `delete_user` (Delete a user) | changes | Deletes a user. Needs a token of a site administrator. |
| `find_user` (Find a user) | reads | Finds a user by username. |
| `list_org_members` (List organisation members) | reads | Lists the members of an organisation, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of an organisation, a page at a time. |
| `remove_from_team` (Remove a user from a team) | changes | Removes a user from a team of an organisation. Nothing changes if they are not a member. |
| `search_users` (Search users) | reads | Searches users by name, username or email, a page at a time. |
| `suspend_user` (Suspend a user) | changes | Stops a user from signing in. Needs a token of a site administrator. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. Needs a token of a site administrator. |

**Privacy defaults** on this connector's connections

- personal: `email`, `full_name`, `name`
- identifier: `id`, `next_page`, `number`, `team`, `url`, `username`
- organisational: `added`, `deleted`, `found`, `is_admin`, `permission`, `removed`, `suspended`
- holds text people outside an AI session can write

## Tested with

- Gitea 28.4.0, live
- Gitea 1.27.3, live

The compatibility report of each release lists the results with their dates.
