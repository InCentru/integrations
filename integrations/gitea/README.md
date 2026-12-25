# Gitea

Manage Gitea users, teams, repositories, protected branches and releases, and follow issues, pull requests and failed workflow runs.

Security alerts are not covered: Gitea does not have them.

## Someone changes team

Pick the person and a colleague from their new team. They
leave the teams the colleague is not in and join the ones the colleague is in. Owner and administrator teams
are given only when you tick that step.

Gitea gives the members of one team at a time, so with more than 500 teams Gitea is left out of this task.

<!-- generated below: do not edit -->

<a id="gitea"></a>

## Reference

Manage Gitea users, teams, repositories, protected branches and releases, and follow issues, pull requests and failed workflow runs.

Key `gitea`, declarative module, version 1.17.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Gitea as an account made for incentru. Managing teams needs an owner of the organisation, and creating, suspending or deleting users a site administrator.
2. Open Applications with the link by the token field and type incentru as the token name. Choose Read for user, and Read and Write for organization (teams and members), issue (issues and pull requests) and repository (repositories, branches, releases and workflow runs). Add Read and Write for admin only to manage users.
3. Click Generate Token and copy it: Gitea shows it only once.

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
| `create_release` (Create a release) | changes | Creates a release, by default a draft only people with write access see. Publishing it notifies repository watchers and creates the tag if missing. |
| `create_user` (Create a user) | changes | Creates a user. Needs a token of a site administrator. |
| `delete_user` (Delete a user) | changes | Deletes a user. Needs a token of a site administrator. |
| `failing_workflow_runs` (List failed workflow runs) | reads | Lists Actions runs failed since a UTC day, newest first, for the organisation, account or one repository. A page may be empty and not the last. |
| `find_user` (Find a user) | reads | Finds a user by username. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows a branch's protection rule: approvals, checks, direct and force pushes, and if it covers several branches. Needs repository administrator. |
| `get_repository` (Get a repository) | reads | Reads a repository: public or private, default branch, archived, stars and forks. In a private organisation, even a public one is seen only by members. |
| `get_team_member` (See if someone is in a team) | reads | Says whether a user is in a team, with the names of both. |
| `list_issues` (List issues and pull requests) | reads | Lists open and closed issues and pull requests in the organisation's repositories, or the account's, a page at a time. |
| `list_org_members` (List organisation members) | reads | Lists the members of an organisation, a page at a time. |
| `list_people` (List people) | reads | Lists the organisation's people, a page at a time; with none set, all users for a site administrator, else only the account. |
| `list_pull_requests` (List open pull requests) | reads | Lists open pull requests of the organisation (else the account) or one repository, newest first. Days are in UTC. |
| `list_releases` (List releases) | reads | Lists the releases of a repository, newest first, a page at a time. Drafts are included when the account can write to the repository. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, or of the account when no organisation is set, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of an organisation, a page at a time. |
| `make_repository_private` (Make a repository private) | changes | Makes a repository and its forks private, seen only by the owner, collaborators and teams with access; stars and watches are removed. |
| `make_repository_public` (Make a repository public) | changes | Makes a repository and its forks, others' too, public to all who reach the server; a non-public organisation still limits this. First check history for secrets. |
| `protect_branch` (Protect a branch) | changes | Protects an unprotected branch: pull requests with approvals (admins can skip them), no direct or force push, no deletion. Refuses if a rule covers it. |
| `remove_from_team` (Remove a user from a team) | changes | Removes a user from a team of an organisation. Nothing changes if they are not a member. |
| `search_users` (Search users) | reads | Searches users by name, username or email, a page at a time. |
| `suspend_user` (Suspend a user) | changes | Stops a user from signing in. Needs a token of a site administrator. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes the rule with exactly this name, so writers can push, force push or delete the branch. A wildcard rule, such as release/*, still protects it. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. Needs a token of a site administrator. |

**Privacy defaults** on this connector's connections

- personal: `email`, `full_name`, `name`
- identifier: `assignees`, `author`, `branch`, `default_branch`, `id`, `next_page`, `number`, `release_id`, `repository`, `rule`, `run_id`, `started_by`, `tag`, `team_id`, `team`, `url`, `username`
- text: `description`, `title`
- organisational: `added`, `admins_included`, `archived`, `by_wildcard`, `changed`, `created`, `deleted`, `draft`, `event`, `force_pushes_allowed`, `forks`, `found`, `is_admin`, `last_sign_in`, `member`, `must_change`, `organisation_private`, `permission`, `prerelease`, `protected`, `published`, `push_limited`, `pushes_allowed`, `removed`, `required_checks`, `required_reviews`, `rule_removed`, `runs`, `stars`, `started`, `state`, `suspended`, `type`, `updated`, `visibility`, `workflow`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Gitea 28.4.0, live
- Gitea 1.27.3, live

The compatibility report of each release lists the results with their dates.
