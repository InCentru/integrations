# Jira

Create, find and read Jira issues, comment on them, assign them and move them along.

<!-- generated below: do not edit -->

<a id="jira"></a>

## Reference

Create, find and read Jira issues, comment on them, assign them, move them along or to another project, and manage versions.

Key `jira`, declarative module, version 1.6.0, published by incentru. Capabilities: test.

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
| `assign_issues` (Assign several issues) | changes | Assigns up to 100 issues to one person, or removes their assignee when no account is given. The result lists the issues Jira refused, with the reason. |
| `count_issues` (Count issues) | reads | Counts issues in every project the account can see, or in one project: created between two days, moved to a done status between them, open now, and open now with a due date that has passed. Jira gives estimates: a very recent change may not be counted yet. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project and returns its key and link. |
| `create_version` (Create a version) | changes | Creates an unreleased version (release) in a project, which issues can then have as fix version. |
| `find_user` (Find a person) | reads | Finds people by name or email. |
| `get_bulk_task` (Check a move between projects) | reads | Says how far a move started by move_issues is: its status (ENQUEUED, RUNNING, COMPLETE, FAILED, CANCEL_REQUESTED, CANCELLED or DEAD), the ids of the issues done and those that failed, with the reasons. COMPLETE only means it has finished: look at failed and inaccessible too. Jira keeps this for 14 days. |
| `get_issue` (Get an issue) | reads | Reads an issue: title, status, type, project, assignee, priority and labels. |
| `get_version` (Get a version) | reads | Reads a version (release) of a project, with how many issues have it as fix version and how many of those are not resolved yet. |
| `list_projects` (List projects) | reads | Lists the projects you can see, a page at a time. |
| `list_transitions` (List transitions) | reads | Lists the workflow steps an issue can move to now. |
| `list_versions` (List a project's versions) | reads | Lists a project's versions (releases) with their dates and whether they are released, archived or overdue, a page at a time. |
| `move_issues` (Move issues to another project) | changes | Starts moving up to 100 issues to another project. All of them get the one issue type given, their subtasks move along, their keys change, and a status the new project does not have becomes its first status. Fields the new project requires keep the value each issue already has; an issue without one is not moved. This only starts the move: get_bulk_task, with the task_id returned, says when it is done and which issues failed. |
| `release_version` (Release a version) | changes | Marks a version as released, or as not released again when released is false. Its issues do not change, not even the unresolved ones; get_version says how many are left. |
| `search_issues` (Search issues) | reads | Finds issues with a JQL query, a page at a time. Relative dates work, such as updated <= -30d AND statusCategory != Done ORDER BY updated ASC for open issues nobody has touched for 30 days. |
| `set_fix_version` (Set the fix version of several issues) | changes | Adds a version to the fix versions of up to 100 issues, takes it off, or makes it their only fix version. The version must exist in each issue's project. The result lists the issues Jira refused, with the reason. |
| `transition_issue` (Move an issue) | changes | Moves an issue through a workflow step, given by its id or name. |
| `transition_issues` (Move several issues to another status) | changes | Moves up to 100 issues through a workflow step, given by the step's name or by the name of the status it leads to, such as Done. Ids are not accepted, because each workflow has its own. An issue that does not offer the step, or whose step asks for more fields, is listed under failed with the reason. |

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
