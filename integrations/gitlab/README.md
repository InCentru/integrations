# GitLab

Manage GitLab users, group members, projects, protected branches and releases, and follow issues, merge requests and pipelines.

Security alerts are not covered: GitLab reports vulnerabilities only in its Ultimate plan.

<!-- generated below: do not edit -->

<a id="gitlab"></a>

## Reference

Manage GitLab users, group members, projects, protected branches and releases, and follow issues, merge requests and pipelines.

Key `gitlab`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to GitLab as the user incentru acts as: an account made for incentru, or a service account.
2. Open your avatar → Edit profile → Access → Personal access tokens, then Generate token → Legacy token.
3. Type incentru as the name, tick the api scope and click Generate token.
4. Copy the token: GitLab shows it only once. Paste it here with the address of your GitLab server.
5. Blocking users and changing group members need an account that is an administrator or an owner of the group.
6. Making a project public or private needs an owner of the project, and protecting branches a maintainer.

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
| `create_release` (Create a release) | changes | Publishes a release of a project at once: GitLab has no draft releases. Everyone who can see the project's releases sees it, and people who follow its releases are notified. It creates the tag from ref when the tag does not exist yet. |
| `failed_pipelines` (List failed pipelines) | reads | Lists the CI/CD pipelines that failed and last changed since a day (UTC), up to the 20 newest of each project. Without project_ids it looks at the 50 projects of the account that were active most recently. Child pipelines are not listed, only the pipeline that started them. more says that projects or pipelines were left out; projects it could not read are listed under failed. |
| `find_user` (Find a user) | reads | Finds users by exact username, by their ID or by a search text. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows whether a branch is protected, who can push to it and merge into it, and whether force pushes are allowed. by_wildcard means a rule for several branches, such as release/*, protects it; that rule's settings are not shown. |
| `get_project` (Get a project) | reads | Reads one project: whether it is public, internal or private, its default branch, whether it is archived and how many stars it has. |
| `list_access_tokens` (List personal access tokens) | reads | Lists the active personal access tokens, the ones that stop working soonest first. An administrator's token sees everyone's tokens, any other token only its own. With expires_before it lists only those that expire on or before that day. It reads at most 10000 tokens. |
| `list_all_merge_requests` (List merge requests in every project) | reads | Lists the merge requests, open, merged and closed, in the projects the access token's account is a member of. It reads at most 1000 projects and 10000 merge requests of each project. |
| `list_group_members` (List group members) | reads | Lists the members of a group, with their access level, a page at a time. |
| `list_groups` (List groups) | reads | Lists the groups the access token's account is a member of, a page at a time. |
| `list_issues` (List issues) | reads | Lists the issues, open and closed, in the projects the access token's account is a member of. It reads at most 1000 projects and 10000 issues of each project. |
| `list_merge_requests` (List open merge requests) | reads | Lists the open merge requests of one project, of a group with its subgroups, or, with neither, of the 50 projects of the account that were active most recently; the ones untouched for longest first. With not_updated_since it lists only those last changed before that day (UTC). Archived projects are left out for a group and for the account's projects. Without a project or group, more says that projects or merge requests were left out. |
| `list_projects` (List projects) | reads | Lists the projects the access token's account is a member of, a page at a time. |
| `list_releases` (List releases) | reads | Lists the releases of a project, newest first, a page at a time. upcoming means the release date is still ahead. |
| `list_users` (List users) | reads | Lists the users who belong to the groups the access token's account is a member of, each once. It reads at most 1000 groups and 10000 members of each group. |
| `make_project_private` (Make a project private) | changes | Makes a project private: only its members, and the members of its group, can then see it. People who could read it because it was public or internal lose access. Forks keep their own visibility, so the code stays readable in a public fork. |
| `make_project_public` (Make a project public) | changes | Makes a project public: anyone who can reach the GitLab server can then read its code, its whole history and its issues without signing in, except for features limited to project members. On gitlab.com that is everyone on the internet. Check first that no passwords, keys or private information are in them, in older versions too. A project in a private or internal group cannot be public until the group is. |
| `protect_branch` (Protect a branch) | changes | Protects a branch that is not protected yet: it sets who can push to it and who can merge into it, and nobody can force push to it or delete it with git. By default nobody pushes directly and maintainers merge. It refuses a branch that is already protected, also by a wildcard rule, because GitLab applies the most permissive rule. It does not require approvals: GitLab offers that only in its paid plans. |
| `remove_from_group` (Remove from a group) | changes | Removes a user from a group. |
| `unblock_user` (Unblock a user) | changes | Lets a blocked user sign in again. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes the protection rule of a branch, so every developer of the project can push to it, force push or delete it. It removes only the rule with exactly this name: a wildcard rule, such as release/*, stays, and the branch remains protected when one covers it. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `assignees`, `author`, `branch`, `default_branch`, `group_id`, `id`, `iid`, `issue_iid`, `next_page`, `note_id`, `path`, `pipeline_id`, `project_id`, `project`, `reference`, `tag`, `url`, `user_id`, `username`
- text: `error`, `group`, `title`
- organisational: `access_level`, `added`, `archived`, `blocked`, `by_wildcard`, `checked`, `count`, `created`, `draft`, `expires`, `failed`, `force_pushes_allowed`, `found`, `labels`, `last_used`, `more`, `pipelines`, `protected`, `released`, `removed`, `rule_removed`, `scopes`, `source`, `stars`, `state`, `target_branch`, `upcoming`, `updated`, `visibility`, `who_can_merge`, `who_can_push`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitLab 19.6.3, live
- GitLab 19.5.10, live
- GitLab API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
