# GitHub

GitHub organisation members, teams and issues: invite and remove people, manage teams, open and comment on issues.

<!-- generated below: do not edit -->

<a id="github"></a>

## Reference

GitHub organisation members, teams and issues: invite and remove people, manage teams, open and comment on issues.

Key `github`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. Use an account that is an owner of the organisation, or create a machine account and make it one.
2. Create a personal access token for that account with the admin:org scope to manage members and teams, and repo (or issues access) to open and comment on issues.
3. Give the token and the organisation name in the connection. If the organisation enforces SAML single sign-on, authorise the token for it.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Access token) | string | required, secret | A personal access token of the account incentru acts as, made under Settings, Developer settings. |
| `organisation` (Organisation) | string | required | The name of the organisation, as in its address. |
| `base_url` (API address) | url | advanced | Only for GitHub Enterprise Server: its API address. https://api.github.com when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add to a team) | changes | Adds a person to a team, or changes their role in it. |
| `comment_on_issue` (Comment on an issue) | changes | Adds a comment to an issue or pull request. |
| `create_issue` (Create an issue) | changes | Opens an issue in a repository. |
| `invite_member` (Invite a member) | changes | Invites a person to the organisation, by GitHub username or by email. |
| `list_members` (List members) | reads | Lists the members of the organisation, a page at a time. |
| `list_teams` (List teams) | reads | Lists the teams of the organisation, a page at a time. |
| `remove_from_team` (Remove from a team) | changes | Removes a person from a team. |
| `remove_member` (Remove a member) | changes | Removes a person from the organisation, with their access to its repositories. |

**Privacy defaults** on this connector's connections

- personal: `name`
- identifier: `comment_id`, `id`, `login`, `next_page`, `number`, `slug`, `team_slug`, `url`, `username`
- organisational: `invited`, `privacy`, `removed`, `role`
- holds text people outside an AI session can write

## Tested with

- GitHub API REST v3, with fixtures, not live

The compatibility report of each release lists the results with their dates.
