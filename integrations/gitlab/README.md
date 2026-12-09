# GitLab

GitLab users, groups and issues: find users, manage group members, open issues and comment on them, block and unblock users.

<!-- generated below: do not edit -->

<a id="gitlab"></a>

## Reference

GitLab users, groups and issues: find users, manage group members, open issues and comment on them, block and unblock users.

Key `gitlab`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. In GitLab, create a user for incentru, or use a service account.
2. Create an access token for it with the api scope. Blocking users and changing group members need an administrator or an owner of the group.
3. Give the GitLab address and the token in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (GitLab address) | url | required | The address of your GitLab server, such as https://gitlab.example.org. |
| `access_token` (Access token) | string | required, secret | A personal or group access token, made under the user menu, Preferences, Access tokens, with the api scope. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Turn off only for a test server with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_issue_comment` (Comment on an issue) | changes | Adds a comment to an issue. |
| `add_to_group` (Add to a group) | changes | Adds a user to a group with an access level. |
| `block_user` (Block a user) | changes | Blocks a user, who then cannot sign in. |
| `create_issue` (Create an issue) | changes | Opens an issue in a project. |
| `find_user` (Find a user) | reads | Finds users by exact username or by a search text. |
| `list_group_members` (List group members) | reads | Lists the members of a group, with their access level, a page at a time. |
| `remove_from_group` (Remove from a group) | changes | Removes a user from a group. |
| `unblock_user` (Unblock a user) | changes | Lets a blocked user sign in again. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `group_id`, `id`, `issue_iid`, `next_page`, `note_id`, `url`, `user_id`, `username`
- organisational: `access_level`, `added`, `blocked`, `found`, `removed`
- holds text people outside an AI session can write

## Tested with

- GitLab 19.6.3, live
- GitLab 19.5.10, live
- GitLab API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
