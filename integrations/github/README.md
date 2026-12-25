# GitHub

Invite and remove people in your GitHub organisation, manage teams, and open and comment on issues.

## Someone changes team

Pick the person and a colleague from their new team. They leave the teams the colleague is not in and join the ones the colleague is in,
as an ordinary member. Teams that give administrator rights, through an organisation role, a team above them or their name, are given
only when you tick that step. Seeing which teams those are needs an owner of the organisation; without that, nothing is changed.

On GitHub Enterprise Server, someone who was added both to a team and to a team under it counts only as a member of the team under
it, so check the list of teams before you start.

GitHub gives the members of one team at a time, so with more than 500 teams GitHub is left out of this task.

<!-- generated below: do not edit -->

<a id="github"></a>

## Reference

Manage the people, teams, repositories and releases of your GitHub organisation, and its issues, pull requests and security alerts.

Key `github`, declarative module, version 1.17.0, published by incentru. Capabilities: test.

**Setup**

1. Type the organisation's name, sign in to GitHub as an owner of the organisation and open the page with the link by the token field.
2. The organisation and the permissions are filled in. Under Repository access choose All repositories, then click Generate token and copy it: GitHub shows it only once. It lasts 366 days.
3. What each permission is for: Members manages people and teams, Custom organization roles shows who has which role, Administration changes who can see a repository and protects branches, Contents makes releases, Issues shows and changes issues, Pull requests and Actions only show those, and the three alerts permissions show security alerts. Remove the ones you don't want incentru to use.
4. A token of someone who is not an owner may wait for an owner's approval: organisation → Settings → Personal access tokens → Pending requests.
5. If the organisation doesn't allow fine-grained tokens, make a classic one at https://github.com/settings/tokens/new?scopes=admin:org,repo&description=incentru. With SAML single sign-on, also authorise it for the organisation with Configure SSO.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `organisation` (Organisation) | string | required | The name of your organisation, as it appears in its address: github.com/<name>. |
| `token` (Access token) | string | required, secret | A token GitHub makes for the account incentru acts as, limited to one organisation and to the permissions you see on its page. A classic token with the scopes admin:org and repo works too. You can delete it at any time on the same page. |
| `base_url` (API address) | url | advanced | Only for GitHub Enterprise Server: the address of its API. Leave as it is for github.com. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add to a team) | changes | Adds a person to a team, or changes their role in it. |
| `cancel_invitation` (Cancel an invitation) | changes | Cancels an invitation nobody has accepted yet. Needs an owner of the organisation. |
| `check_teams` (Check teams for administrator rights) | reads | Reads teams and the teams above them, and says which hold an organisation role that gives administrator rights, their own or from a team above. Teams that no longer exist are left out. Needs an owner of the organisation. |
| `comment_on_issue` (Comment on an issue) | changes | Adds a comment to an issue or pull request. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `create_release` (Create a release) | changes | Creates a release, by default a draft only people with write access see. Publishing it notifies release watchers and creates the tag if missing. |
| `failing_workflow_runs` (List failed workflow runs) | reads | Lists failed GitHub Actions runs since a day, the 20 newest per repository (default: 50 last pushed to). It says what was left out or unreadable. |
| `get_branch_protection` (Show a branch's protection) | reads | Shows whether a branch is protected and how: approvals, checks, admins, force push and deletion. Rulesets are not shown, so rules may still apply. |
| `get_repository` (Get a repository) | reads | Reads a repository: public, private or internal, default branch, whether archived, and its star and fork counts. |
| `get_team_member` (See someone's role in a team) | reads | Says whether a person is in a team and with which role, with the names of both. An invitation they have not accepted yet has the state pending. |
| `invite_member` (Invite a member) | changes | Invites a person to the organisation, by GitHub username or by email. |
| `list_direct_team_members` (List a team's own members) | reads | Lists the people who were added to a team itself. The members of the teams under it, whom GitHub counts as members too, are left out. |
| `list_invitations` (List invitations) | reads | Lists the invitations to the organisation that nobody has accepted yet, or only the one sent to an email address. Needs an owner of the organisation. |
| `list_issues` (List issues and pull requests) | reads | Lists the issues and pull requests of the organisation's repositories that the access token can see, a page at a time. |
| `list_members` (List members) | reads | Lists the members of the organisation, a page at a time, with whether each is an owner (admin). It reads at most 1000 owners. |
| `list_pull_requests` (List open pull requests) | reads | Lists open pull requests of the organisation or one repository, longest untouched first, skipping archived ones. At most 1000 are listed; total can be higher. |
| `list_releases` (List releases) | reads | Lists the releases of a repository, newest first, a page at a time. Drafts are included when the account can write to the repository. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of the organisation, a page at a time. |
| `make_repository_private` (Make a repository private) | changes | Makes a repository private, for people with access only. GitHub removes its stars and watchers; forks made while it was public stay public. |
| `make_repository_public` (Make a repository public) | changes | Makes a repository public: anyone can read its code, history, issues and pull requests. First check for passwords, keys or private data, in old versions too. |
| `protect_branch` (Protect a branch) | changes | Protects an unprotected branch: pull requests with approvals, no force push or deletion; admins can bypass. Refuses a protected one: see its protection. |
| `remove_from_team` (Remove from a team) | changes | Removes a person from a team. |
| `remove_member` (Remove a member) | changes | Removes a person from the organisation, with their access to its repositories. |
| `security_alerts` (List open security alerts) | reads | Lists open security alerts (dependencies, code, secrets), up to 300 of each, never the secret itself. Kinds not checked are listed as unavailable, with why. |
| `set_team_role` (Set someone's role in a team) | changes | Gives a person the role member or maintainer in a team, adding them if needed; none takes them out. |
| `unprotect_branch` (Remove a branch's protection) | changes | Removes a branch's protection rules, so anyone with write access can push, force push or delete it. Rulesets stay. |

**Privacy defaults** on this connector's connections

- personal: `email`, `name`
- identifier: `above`, `assignees`, `author`, `branch`, `comment_id`, `default_branch`, `id`, `invitation_id`, `login`, `next_after`, `next_page`, `number`, `release_id`, `repository`, `run_id`, `slug`, `started_by`, `tag`, `team_slug`, `team`, `url`, `username`
- text: `description`, `error`, `reason`, `title`
- organisational: `admin`, `admins_included`, `alerts`, `archived`, `cancelled`, `changed`, `checked`, `code_owner_review`, `created`, `deletion_allowed`, `draft`, `event`, `failed`, `force_pushes_allowed`, `forks`, `incomplete`, `invited`, `kind`, `member`, `more`, `owner`, `package`, `prerelease`, `previous_role`, `privacy`, `protected`, `published`, `pull_request_required`, `push_limited`, `removed`, `required_checks`, `required_reviews`, `role`, `runs`, `severity`, `stars`, `state`, `total`, `two_step`, `type`, `unavailable`, `updated`, `visibility`, `workflow`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitHub API REST v3, with fixtures, not live

The compatibility report of each release lists the results with their dates.
