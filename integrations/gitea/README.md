# Gitea

Find, add and suspend Gitea users, manage teams and organisation members, and open issues.

<!-- generated below: do not edit -->

<a id="gitea"></a>

## Reference

Find, add and suspend Gitea users, manage teams and organisation members, and open issues.

Key `gitea`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Gitea as the user incentru acts as: an account made for incentru. Make it a site administrator if it should create, suspend or delete users; otherwise an owner of the organisation is enough for teams.
2. Open your avatar → Settings → Applications.
3. Under Manage Access Tokens, type incentru as the token name and choose the permissions: user and organization for managing users and organisations, issue for opening issues. Choose Read and Write for each; for managing users also choose admin.
4. Click Generate Token and copy it: Gitea shows it only once. Paste it here with the address of your server.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Gitea server, as you open it in your browser. Leave out /api/v1. |
| `token` (Access token) | string | required, secret | An access token of the Gitea user incentru acts as. You can delete it at any time on the same page. |
| `organisation` (Default organisation) | string |  | The organisation the team and member actions use when none is named. It is the name in the organisation's address on your server. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, when the server certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add a user to a team) | changes | Adds a user to a team of an organisation. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `create_user` (Create a user) | changes | Creates a user. Needs a token of a site administrator. |
| `delete_user` (Delete a user) | changes | Deletes a user. Needs a token of a site administrator. |
| `find_user` (Find a user) | reads | Finds a user by username. |
| `list_issues` (List issues and pull requests) | reads | Lists the issues and pull requests, open and closed, in the repositories of the organisation, or of the account when no organisation is set, a page at a time. |
| `list_org_members` (List organisation members) | reads | Lists the members of an organisation, a page at a time. |
| `list_people` (List people) | reads | Lists the people of the organisation; with no organisation set, every user when the account is a site administrator, otherwise only the account itself. A page at a time. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, or of the account when no organisation is set, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of an organisation, a page at a time. |
| `remove_from_team` (Remove a user from a team) | changes | Removes a user from a team of an organisation. Nothing changes if they are not a member. |
| `search_users` (Search users) | reads | Searches users by name, username or email, a page at a time. |
| `suspend_user` (Suspend a user) | changes | Stops a user from signing in. Needs a token of a site administrator. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. Needs a token of a site administrator. |

**Privacy defaults** on this connector's connections

- personal: `email`, `full_name`, `name`
- identifier: `assignees`, `author`, `id`, `next_page`, `number`, `repository`, `team`, `url`, `username`
- text: `title`
- organisational: `added`, `archived`, `created`, `deleted`, `found`, `is_admin`, `permission`, `removed`, `state`, `suspended`, `type`, `updated`, `visibility`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Gitea 28.4.0, live
- Gitea 1.27.3, live

The compatibility report of each release lists the results with their dates.
