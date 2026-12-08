# Jira

Issues in Jira: create, read, search, comment on, assign and move issues through their workflow, and find people.

<!-- generated below: do not edit -->

<a id="jira"></a>

## Reference

Issues in Jira: create, read, search, comment on, assign and move issues through their workflow, and find people.

Key `jira`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create an Atlassian account for incentru, or use an existing one.
2. Give it access to the projects the actions use, with permission to browse, create and edit issues, add comments, assign and transition issues.
3. Signed in as that account, create an API token in the Atlassian account settings.
4. Give the site address, the account email and the token in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address of your Jira site. |
| `email` (Account email) | string |  | The email address of the Jira account incentru acts as. |
| `api_token` (API token) | string | secret | An API token of that account, made in the Atlassian account settings under Security, API tokens. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_comment` (Add a comment) | changes | Adds a comment to an issue. |
| `assign_issue` (Assign an issue) | changes | Assigns an issue to a person, or removes the assignee when no account is given. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project and returns its key and link. |
| `find_user` (Find a person) | reads | Finds people by name or email. |
| `get_issue` (Get an issue) | reads | Reads an issue: title, status, type, project, assignee, priority and labels. |
| `list_transitions` (List transitions) | reads | Lists the workflow steps an issue can move to now. |
| `search_issues` (Search issues) | reads | Finds issues with a JQL query, a page at a time. |
| `transition_issue` (Move an issue) | changes | Moves an issue through a workflow step, given by its id or name. |

**Privacy defaults** on this connector's connections

- personal: `assignee`, `display_name`, `email`, `name`
- identifier: `account_id`, `assignee_account_id`, `comment_id`, `id`, `issue_key`, `key`, `project_key`, `url`
- text: `labels`, `summary`
- organisational: `assigned`, `found`, `issue_type`, `priority`, `to`, `transitioned`
- holds text people outside an AI session can write

## Tested with

- Jira API REST v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
