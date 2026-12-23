# GitHub

Invite and remove people in your GitHub organisation, manage teams, and open and comment on issues.

<!-- generated below: do not edit -->

<a id="github"></a>

## Reference

Manage the people, teams, repositories and releases of your GitHub organisation, and its issues, pull requests and security alerts.

Key `github`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to GitHub with an account that is an owner of the organisation, or make a separate account for incentru and ask an owner to make it one.
2. Open your profile picture → Settings → Developer settings → Personal access tokens → Tokens (classic) and click Generate new token (classic).
3. Type incentru as the note and tick admin:org (to manage members and teams) and repo (to work with issues, repositories, releases and security alerts).
4. Click Generate token and copy it: GitHub shows it only once. Paste it here with the organisation name.
5. If the organisation uses SAML single sign-on, open the token in your list of tokens and click Configure SSO, then Authorize next to the organisation.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Access token (classic)) | string | required, secret | A personal access token made for the account incentru acts as. It lets incentru manage the organisation's members, teams and repositories and work with issues. You can delete it at any time on the same page. |
| `organisation` (Organisation) | string | required | The name of your organisation, as it appears in its address: github.com/<name>. |
| `base_url` (API address) | url | advanced | Only for GitHub Enterprise Server: the address of its API. Leave as it is for github.com. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add to a team) | changes | Adds a person to a team, or changes their role in it. |
| `comment_on_issue` (Comment on an issue) | changes | Adds a comment to an issue or pull request. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `create_release` (Create a release) | changes | Creates a release of a repository. It is a draft, which only people who can write to the repository see, unless draft is false. Publishing notifies the people who watch the releases, and creates the tag when it does not exist yet. |
| `failing_workflow_runs` (List failed workflow runs) | reads | Lists the GitHub Actions runs that ended in failure since a day, up to the 20 newest of each repository. Without repositories it looks at the 50 the organisation pushed to most recently. more says that repositories or runs were left out; repositories it could not read are listed under failed. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows whether a branch is protected and by which rules: the approvals a pull request needs, the checks that must pass, and whether administrators are bound by them and force pushes or deleting are allowed. It shows classic branch protection only, not rulesets, so a branch that is not protected here may still have rules. |
| `get_repository` (Get a repository) | reads | Reads one repository: whether it is public, private or internal, its default branch, whether it is archived, and how many stars and forks it has. |
| `invite_member` (Invite a member) | changes | Invites a person to the organisation, by GitHub username or by email. |
| `list_issues` (List issues and pull requests) | reads | Lists the issues and pull requests of the organisation's repositories that the access token can see, a page at a time. |
| `list_members` (List members) | reads | Lists the members of the organisation, a page at a time, with whether each is an owner (admin). It reads at most 1000 owners. |
| `list_pull_requests` (List open pull requests) | reads | Lists the open pull requests of the organisation, or of one repository, the ones untouched for longest first. With not_updated_since it lists only those last changed before that day. Archived repositories are left out. GitHub's search gives at most 1000 results, so total can be larger than what the pages show. |
| `list_releases` (List releases) | reads | Lists the releases of a repository, newest first, a page at a time. Drafts are included when the account can write to the repository. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of the organisation, a page at a time. |
| `make_repository_private` (Make a repository private) | changes | Makes a repository private, so only people with access to it can read it. GitHub removes its stars and watchers, and forks others made while it was public stay public. |
| `make_repository_public` (Make a repository public) | changes | Makes a repository public: anyone on the internet can then read its code, its whole history, its issues and its pull requests. Check first that no passwords, keys or private information are in them, in older versions too. |
| `protect_branch` (Protect a branch) | changes | Protects a branch that is not protected yet: changes need a pull request with the number of approvals given, and nobody can force push to it or delete it. Administrators of the repository can still bypass the pull request. It refuses a branch that is already protected, because it would replace all its rules; get_branch_protection shows them. |
| `remove_from_team` (Remove from a team) | changes | Removes a person from a team. |
| `remove_member` (Remove a member) | changes | Removes a person from the organisation, with their access to its repositories. |
| `security_alerts` (List open security alerts) | reads | Lists the organisation's open security alerts: dependencies with known vulnerabilities (dependabot), problems found in the code (code_scanning) and passwords or keys found in repositories (secret_scanning), up to 300 of each. It never returns a secret that was found, only its type and a link. Kinds that are turned off, not part of the plan or not open to the account are listed under unavailable, with GitHub's reason, so an empty list does not mean there are none. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes all protection rules of a branch, so anyone who can write to the repository can push to it, force push or delete it. Rulesets that cover the branch stay. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `assignees`, `author`, `branch`, `comment_id`, `default_branch`, `id`, `login`, `next_page`, `number`, `release_id`, `repository`, `run_id`, `slug`, `started_by`, `tag`, `team_slug`, `url`, `username`
- text: `description`, `error`, `reason`, `title`
- organisational: `admin`, `admins_included`, `alerts`, `archived`, `checked`, `code_owner_review`, `created`, `deletion_allowed`, `draft`, `event`, `failed`, `force_pushes_allowed`, `forks`, `incomplete`, `invited`, `kind`, `more`, `package`, `prerelease`, `privacy`, `protected`, `published`, `pull_request_required`, `push_limited`, `removed`, `required_checks`, `required_reviews`, `role`, `runs`, `severity`, `stars`, `state`, `total`, `type`, `unavailable`, `updated`, `visibility`, `workflow`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitHub API REST v3, with fixtures, not live

The compatibility report of each release lists the results with their dates.
