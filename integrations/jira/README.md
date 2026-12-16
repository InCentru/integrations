# Jira

Create, find and read Jira issues, comment on them, assign them and move them along.

<!-- generated below: do not edit -->

<a id="jira"></a>

## Reference

Create, find and read Jira issues, comment on them, assign them and move them along.

Key `jira`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. Use an Atlassian account for incentru, or create one, and give it access to the projects incentru should work with, with permission to browse, create and edit issues, add comments, assign and transition issues.
2. Signed in as that account, open https://id.atlassian.com/manage-profile/security/api-tokens (Security → Create and manage API tokens).
3. Click Create API token, type incentru as the name, choose when it expires and click Create.
4. Copy the token: Atlassian shows it only once. Paste it here with the account email and the address of your Jira site.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address you open your Jira site at. |
| `email` (Account email) | string |  | The email address of the Atlassian account incentru acts as. |
| `api_token` (API token) | string | secret | An API token of that account. It is used instead of a password. You can revoke it at any time on the same page. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_comment` (Add a comment) | changes | Adds a comment to an issue. |
| `assign_issue` (Assign an issue) | changes | Assigns an issue to a person, or removes the assignee when no account is given. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project and returns its key and link. |
| `find_user` (Find a person) | reads | Finds people by name or email. |
| `get_issue` (Get an issue) | reads | Reads an issue: title, status, type, project, assignee, priority and labels. |
| `list_projects` (List projects) | reads | Lists the projects you can see, a page at a time. |
| `list_transitions` (List transitions) | reads | Lists the workflow steps an issue can move to now. |
| `search_issues` (Search issues) | reads | Finds issues with a JQL query, a page at a time. |
| `transition_issue` (Move an issue) | changes | Moves an issue through a workflow step, given by its id or name. |

**Privacy defaults** on this connector's connections

- personal: `assignee_email`, `assignee`, `display_name`, `email`, `lead`, `name`, `reporter_email`, `reporter`
- identifier: `account_id`, `assignee_account_id`, `comment_id`, `id`, `issue_key`, `key`, `project_key`, `project`, `reporter_account_id`, `url`
- text: `labels`, `summary`
- organisational: `assigned`, `count`, `created`, `found`, `issue_type`, `next_start`, `priority`, `project_name`, `project_type`, `status_category`, `to`, `transitioned`, `updated`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Jira API REST v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
