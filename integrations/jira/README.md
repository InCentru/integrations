# Jira

Create, find and read Jira issues, comment on them, assign them and move them along.

<!-- generated below: do not edit -->

<a id="jira"></a>

## Reference

Create, find and read Jira issues, comment on them, assign them, move them along or to another project, and manage versions.

Key `jira`, declarative module, version 1.7.0, published by incentru. Capabilities: test.

**Setup**

1. Use an Atlassian account for incentru, or create one, and give it access to the projects incentru should work with, with permission to browse, create and edit issues, add comments, assign and transition issues.
2. To move issues to another project, also give the account the global permission Make bulk changes (Jira settings → System → Global permissions). To create or release versions, it needs the permission Administer projects in the project.
3. Signed in as that account, open https://id.atlassian.com/manage-profile/security/api-tokens (Security → Create and manage API tokens).
4. Click Create API token, type incentru as the name, choose when it expires and click Create.
5. Copy the token: Atlassian shows it only once. Paste it here with the account email and the address of your Jira site.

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
| `assign_issues` (Assign several issues) | changes | Assigns up to 100 issues to one person, or unassigns them when no account is given. Lists those Jira refused, with why. |
| `count_issues` (Count issues) | reads | Counts issues, in all projects or one: created and done between two days, open now and overdue. Estimates: very recent changes may be missing. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project and returns its key and link. |
| `create_version` (Create a version) | changes | Creates an unreleased version (release) in a project, which issues can then have as fix version. |
| `find_user` (Find a person) | reads | Finds people by name or email. |
| `get_bulk_task` (Check a move between projects) | reads | Shows a move's status, done and failed issues, kept 14 days. COMPLETE only means finished: check for failed and inaccessible issues too. |
| `get_issue` (Get an issue) | reads | Reads an issue: title, status, type, project, assignee, priority and labels. |
| `get_version` (Get a version) | reads | Reads a version (release) of a project, with how many issues have it as fix version and how many of those are not resolved yet. |
| `list_projects` (List projects) | reads | Lists the projects you can see, a page at a time. |
| `list_transitions` (List transitions) | reads | Lists the workflow steps an issue can move to now. |
| `list_versions` (List a project's versions) | reads | Lists a project's versions (releases) with their dates and whether they are released, archived or overdue, a page at a time. |
| `move_issues` (Move issues to another project) | changes | Starts moving up to 100 issues and subtasks to a project as one type: keys change, unknown statuses reset, issues missing required fields stay. Check it after. |
| `release_version` (Release a version) | changes | Marks a version released, or not released if "Mark as released" is off. Its issues stay as they are; "Get a version" counts the unresolved ones. |
| `search_issues` (Search issues) | reads | Finds issues with JQL, a page at a time. Relative dates work, such as updated <= -30d AND statusCategory != Done for stale open issues. |
| `set_fix_version` (Set the fix version of several issues) | changes | Adds a fix version to up to 100 issues, removes it, or makes it their only one. It must exist in their projects; refused issues are listed with why. |
| `transition_issue` (Move an issue) | changes | Moves an issue through a workflow step, given by its id or name. |
| `transition_issues` (Move several issues to another status) | changes | Moves up to 100 issues by step or target status name, such as Done (no ids). Those lacking the step or needing more fields are listed under failed. |

**Privacy defaults** on this connector's connections

- personal: `assignee_email`, `assignee`, `display_name`, `email`, `lead`, `name`, `person`, `reporter_email`, `reporter`
- identifier: `account_id`, `assignee_account_id`, `comment_id`, `done`, `id`, `issue_id`, `issue_key`, `key`, `processed`, `project_key`, `project`, `reporter_account_id`, `task_id`, `url`, `version_id`
- text: `description`, `error`, `labels`, `summary`
- organisational: `archived`, `assigned`, `closed`, `count`, `created`, `due_date`, `failed`, `fix_versions`, `found`, `inaccessible`, `issue_type`, `issues`, `moved`, `next_start`, `open_now`, `opened`, `overdue`, `priority`, `progress`, `project_name`, `project_type`, `release_date`, `released`, `start_date`, `started`, `status_category`, `status`, `to`, `total`, `transitioned`, `unresolved`, `updated`, `version_name`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Jira API REST v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
