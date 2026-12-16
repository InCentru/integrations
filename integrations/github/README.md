# GitHub

Invite and remove people in your GitHub organisation, manage teams, and open and comment on issues.

<!-- generated below: do not edit -->

<a id="github"></a>

## Reference

Invite and remove people in your GitHub organisation, manage teams, and open and comment on issues.

Key `github`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to GitHub with an account that is an owner of the organisation, or make a separate account for incentru and ask an owner to make it one.
2. Open your profile picture → Settings → Developer settings → Personal access tokens → Tokens (classic) and click Generate new token (classic).
3. Type incentru as the note and tick admin:org (to manage members and teams) and repo (to open and comment on issues).
4. Click Generate token and copy it: GitHub shows it only once. Paste it here with the organisation name.
5. If the organisation uses SAML single sign-on, open the token in your list of tokens and click Configure SSO, then Authorize next to the organisation.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Access token (classic)) | string | required, secret | A personal access token made for the account incentru acts as. It lets incentru manage the organisation's members and teams and work with issues. You can delete it at any time on the same page. |
| `organisation` (Organisation) | string | required | The name of your organisation, as it appears in its address: github.com/<name>. |
| `base_url` (API address) | url | advanced | Only for GitHub Enterprise Server: the address of its API. Leave as it is for github.com. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add to a team) | changes | Adds a person to a team, or changes their role in it. |
| `comment_on_issue` (Comment on an issue) | changes | Adds a comment to an issue or pull request. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `invite_member` (Invite a member) | changes | Invites a person to the organisation, by GitHub username or by email. |
| `list_issues` (List issues and pull requests) | reads | Lists the issues and pull requests of the organisation's repositories that the access token can see, a page at a time. |
| `list_members` (List members) | reads | Lists the members of the organisation, a page at a time. |
| `list_repositories` (List repositories) | reads | Lists the repositories of the organisation, a page at a time. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of the organisation, a page at a time. |
| `remove_from_team` (Remove from a team) | changes | Removes a person from a team. |
| `remove_member` (Remove a member) | changes | Removes a person from the organisation, with their access to its repositories. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `assignees`, `author`, `comment_id`, `id`, `login`, `next_page`, `number`, `repository`, `slug`, `team_slug`, `url`, `username`
- text: `title`
- organisational: `archived`, `created`, `invited`, `privacy`, `removed`, `role`, `state`, `type`, `updated`, `visibility`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- GitHub API REST v3, with fixtures, not live

The compatibility report of each release lists the results with their dates.
