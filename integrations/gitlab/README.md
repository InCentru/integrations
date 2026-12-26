# GitLab

Manage GitLab users, group members, projects, protected branches and releases, and follow issues, merge requests and pipelines.

Security alerts are not covered: GitLab reports vulnerabilities only in its Ultimate plan.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is in,
with the role the colleague has there. The roles of maintainer and owner are given only when you tick that step. Projects and
subgroups the person was added to one by one stay as they are, and so do groups that are filled from LDAP or SAML. When the
colleague's access to a group ends on a day, the person's does not: set one yourself if it should.

GitLab gives the members of one group at a time, so with more than 500 groups GitLab is left out of this task.

<!-- generated below: do not edit -->

<a id="gitlab"></a>

## Reference

Manage GitLab users, group members, projects, protected branches and releases, and follow issues, merge requests and pipelines.

Key `gitlab`, declarative module, version 1.18.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to GitLab as the user incentru acts as: an account made for incentru, or a service account.
2. Open the page with the link by the token field. The name and the api scope are filled in: choose an expiry date, click Generate token and copy the token. GitLab shows it only once.
3. What the account may do decides the rest. Changing group members and making a project public or private need an owner, protecting branches a maintainer, and blocking users an administrator of the server.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (GitLab address) | url | required | The address of your GitLab server, as you open it in your browser. |
| `access_token` (Access token) | string | required, secret | A personal access token of the account incentru acts as. The api scope lets it read and make changes; read_api is enough to only read. You can revoke it at any time on the same page. |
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
| `create_release` (Create a release) | changes | Publishes a release at once (GitLab has no drafts); people following releases are notified. Creates the tag from ref if missing. |
| `failed_pipelines` (List failed pipelines) | reads | Lists pipelines failed since a UTC day, 20 newest per project (default: 50 last active projects), no child ones. It says what was left out or unreadable. |
| `find_user` (Find a user) | reads | Finds users by exact username, by their ID or by a search text. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows if a branch is protected, who can push and merge, and whether force push is allowed. Says if only a rule like release/* covers it (settings not shown). |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user was added to a group itself, with their role and the names of both. Access they have through a parent group is not counted. |
| `get_project` (Get a project) | reads | Reads one project: whether it is public, internal or private, its default branch, whether it is archived and how many stars it has. |
| `list_access_tokens` (List personal access tokens) | reads | Lists active personal access tokens, soonest to expire first, at most 10000. An administrator's token sees everyone's, others only their own. |
| `list_all_merge_requests` (List merge requests in every project) | reads | Lists open, merged and closed merge requests in the account's projects; at most 1000 projects and 10000 merge requests each. |
| `list_group_members` (List group members) | reads | Lists the members of a group, with their access level, a page at a time. |
| `list_groups` (List groups) | reads | Lists the groups the access token's account is a member of, a page at a time. |
| `list_issues` (List issues) | reads | Lists open and closed issues in the projects of the token's account; at most 1000 projects and 10000 issues each. |
| `list_merge_requests` (List open merge requests) | reads | Lists open merge requests of a project, group or 50 last active projects, longest untouched first; the last two skip archived ones. Says if some are left out. |
| `list_projects` (List projects) | reads | Lists the projects the access token's account is a member of, a page at a time. |
| `list_releases` (List releases) | reads | Lists a project's releases, newest first, a page at a time. Those dated in the future are marked as upcoming. |
| `list_users` (List users) | reads | Lists users in the groups of the token's account, each once; at most 1000 groups and 10000 members per group. |
| `make_project_private` (Make a project private) | changes | Makes a project private, seen only by members of it and of its group; others lose access. Forks keep their visibility, so a public fork still shows the code. |
| `make_project_public` (Make a project public) | changes | Makes a project public: anyone reaching the server can read its code, history and issues. Check for secrets first, old versions too. Its group must be public. |
| `protect_branch` (Protect a branch) | changes | Protects an unprotected branch: sets who pushes and merges, blocks force push and deletion, requires no approvals. Refuses if a rule, wildcard too, covers it. |
| `remove_from_group` (Remove from a group) | changes | Removes a user from a group, and from its subgroups and projects they were added to, unless you keep those; it is not an error when they are not in it. |
| `unblock_user` (Unblock a user) | changes | Lets a blocked user sign in again. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes the rule with exactly this name, letting developers push, force push or delete the branch. A wildcard rule, such as release/*, still protects it. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `assignees`, `author`, `branch`, `default_branch`, `group_id`, `id`, `iid`, `issue_iid`, `next_page`, `note_id`, `path`, `pipeline_id`, `project_id`, `project`, `reference`, `tag`, `url`, `user_id`, `username`
- text: `error`, `group`, `title`
- organisational: `access_level`, `added`, `admin`, `archived`, `blocked`, `by_wildcard`, `changed`, `checked`, `count`, `created`, `draft`, `expires_at`, `expires`, `failed`, `force_pushes_allowed`, `found`, `labels`, `last_used`, `member`, `more`, `pipelines`, `previous_expires_at`, `previous_role`, `protected`, `released`, `removed`, `role`, `rule_removed`, `scopes`, `source`, `stars`, `state`, `synced`, `target_branch`, `two_step`, `upcoming`, `updated`, `visibility`, `who_can_merge`, `who_can_push`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitLab 19.6.3, live
- GitLab 19.5.10, live
- GitLab API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
