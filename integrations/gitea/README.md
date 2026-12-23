# Gitea

Manage Gitea users, teams, repositories, protected branches and releases, and follow issues, pull requests and failed workflow runs.

Security alerts are not covered: Gitea does not have them.

<!-- generated below: do not edit -->

<a id="gitea"></a>

## Reference

Manage Gitea users, teams, repositories, protected branches and releases, and follow issues, pull requests and failed workflow runs.

Key `gitea`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Gitea as the user incentru acts as: an account made for incentru. Make it a site administrator if it should create, suspend or delete users; otherwise an owner of the organisation is enough for teams.
2. Open your avatar → Settings → Applications.
3. Under Manage Access Tokens, type incentru as the token name and choose the permissions: user and organization for managing users and organisations, issue for issues and pull requests, repository for repositories, branches, releases and workflow runs. Choose Read and Write for each; for managing users also choose admin.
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
| `create_release` (Create a release) | changes | Creates a release of a repository. It is a draft, which only people who can write to the repository see, unless draft is false. Publishing notifies the people who watch the repository, and creates the tag when it does not exist yet. |
| `create_user` (Create a user) | changes | Creates a user. Needs a token of a site administrator. |
| `delete_user` (Delete a user) | changes | Deletes a user. Needs a token of a site administrator. |
| `failing_workflow_runs` (List failed workflow runs) | reads | Lists the Gitea Actions runs that ended in failure and started since a day (UTC), the newest first: of the organisation, of the account when no organisation is set, or of one repository. Gitea cannot filter by date, so a page can hold few runs or none and still have a next_page. |
| `find_user` (Find a user) | reads | Finds a user by username. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows whether a branch is protected, by which rule, and what the rule sets: the approvals a pull request needs, the checks that must pass, and whether direct pushes and force pushes are allowed. by_wildcard means the rule covers several branches, such as release/*. The account must be an administrator of the repository. |
| `get_repository` (Get a repository) | reads | Reads one repository: whether it is public or private, its default branch, whether it is archived, and how many stars and forks it has. organisation_private means its organisation is private, so even a public repository is seen only by the organisation's members. |
| `list_issues` (List issues and pull requests) | reads | Lists the issues and pull requests, open and closed, in the repositories of the organisation, or of the account when no organisation is set, a page at a time. |
| `list_org_members` (List organisation members) | reads | Lists the members of an organisation, a page at a time. |
| `list_people` (List people) | reads | Lists the people of the organisation; with no organisation set, every user when the account is a site administrator, otherwise only the account itself. A page at a time. |
| `list_pull_requests` (List open pull requests) | reads | Lists the open pull requests of the organisation, of the account when no organisation is set, or of one repository, the newest first. With not_updated_since it lists only those last changed before that day (UTC). |
| `list_releases` (List releases) | reads | Lists the releases of a repository, newest first, a page at a time. Drafts are included when the account can write to the repository. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, or of the account when no organisation is set, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of an organisation, a page at a time. |
| `make_repository_private` (Make a repository private) | changes | Makes a repository private: only its owner, its collaborators and the teams that have access to it can then see it. Gitea makes its forks private too, and removes the stars and watches people gave them. |
| `make_repository_public` (Make a repository public) | changes | Makes a repository public: anyone who can reach the Gitea server can then read its code, its whole history, its issues and its pull requests, without signing in unless the server requires it. When its organisation is limited or private, only people who can see the organisation can. Gitea makes the repository's forks public too, also those in other people's accounts. Check first that no passwords, keys or private information are in them, in older versions too. |
| `protect_branch` (Protect a branch) | changes | Protects a branch that is not protected yet: changes need a pull request with the number of approvals given, and nobody can push to it directly, force push to it or delete it. Administrators of the repository can still merge without the approvals. It refuses a branch that is already protected, also by a wildcard rule; get_branch_protection shows the rule. |
| `remove_from_team` (Remove a user from a team) | changes | Removes a user from a team of an organisation. Nothing changes if they are not a member. |
| `search_users` (Search users) | reads | Searches users by name, username or email, a page at a time. |
| `suspend_user` (Suspend a user) | changes | Stops a user from signing in. Needs a token of a site administrator. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes the protection rule of a branch, so anyone who can write to the repository can push to it, force push or delete it. It removes only the rule with exactly this name: a wildcard rule, such as release/*, stays, and the branch remains protected when one covers it. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. Needs a token of a site administrator. |

**Privacy defaults** on this connector's connections

- personal: `email`, `full_name`, `name`
- identifier: `assignees`, `author`, `branch`, `default_branch`, `id`, `next_page`, `number`, `release_id`, `repository`, `rule`, `run_id`, `started_by`, `tag`, `team`, `url`, `username`
- text: `description`, `title`
- organisational: `added`, `admins_included`, `archived`, `by_wildcard`, `created`, `deleted`, `draft`, `event`, `force_pushes_allowed`, `forks`, `found`, `is_admin`, `organisation_private`, `permission`, `prerelease`, `protected`, `published`, `push_limited`, `pushes_allowed`, `removed`, `required_checks`, `required_reviews`, `rule_removed`, `runs`, `stars`, `started`, `state`, `suspended`, `type`, `updated`, `visibility`, `workflow`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Gitea 28.4.0, live
- Gitea 1.27.3, live

The compatibility report of each release lists the results with their dates.
