# GitLab

Find GitLab users, block or unblock them, manage group members, and open and comment on issues.

<!-- generated below: do not edit -->

<a id="gitlab"></a>

## Reference

Find GitLab users, block or unblock them, manage group members, and open and comment on issues.

Key `gitlab`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to GitLab as the user incentru acts as: an account made for incentru, or a service account.
2. Open your avatar → Edit profile → Access → Personal access tokens, then Generate token → Legacy token.
3. Type incentru as the name, tick the api scope and click Generate token.
4. Copy the token: GitLab shows it only once. Paste it here with the address of your GitLab server.
5. Blocking users and changing group members need an account that is an administrator or an owner of the group.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (GitLab address) | url | required | The address of your GitLab server, as you open it in your browser. |
| `access_token` (Access token) | string | required, secret | A personal access token for the account incentru acts as, with the api scope. You can revoke it at any time on the same page. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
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
| `list_groups` (List groups) | reads | Lists the groups the access token's account is a member of, a page at a time. |
| `list_issues` (List issues) | reads | Lists the issues, open and closed, in the projects the access token's account is a member of. It reads at most 1000 projects and 10000 issues of each project. |
| `list_projects` (List projects) | reads | Lists the projects the access token's account is a member of, a page at a time. |
| `list_users` (List users) | reads | Lists the users who belong to the groups the access token's account is a member of, each once. It reads at most 1000 groups and 10000 members of each group. |
| `remove_from_group` (Remove from a group) | changes | Removes a user from a group. |
| `unblock_user` (Unblock a user) | changes | Lets a blocked user sign in again. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `assignees`, `author`, `group_id`, `id`, `iid`, `issue_iid`, `next_page`, `note_id`, `path`, `project_id`, `project`, `reference`, `url`, `user_id`, `username`
- text: `group`, `title`
- organisational: `access_level`, `added`, `archived`, `blocked`, `created`, `found`, `labels`, `removed`, `state`, `updated`, `visibility`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitLab 19.6.3, live
- GitLab 19.5.10, live
- GitLab API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
