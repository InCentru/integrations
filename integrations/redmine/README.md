# Redmine

Create and update Redmine issues, manage users and who is in each project, and list projects.

<!-- generated below: do not edit -->

<a id="redmine"></a>

## Reference

Create and update Redmine issues, one or many at a time, plan them in versions, manage users and who is in each project, and list projects.

Key `redmine`, declarative module, version 1.9.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Redmine as an administrator and open Administration → Settings → API. Tick Enable REST web service and click Save.
2. Create a Redmine user for incentru under Administration → Users. Make it an administrator if incentru should manage or list users; otherwise add it as a member of the projects it works in.
3. To let incentru create and change versions, give its role in the project the permission Manage versions under Administration → Roles and permissions.
4. Sign in as that user and open My account.
5. In the right-hand column, under API access key, click Show and copy the key.
6. Paste the key here with your server's address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Redmine server, without a path after the host name. |
| `api_key` (API access key) | string | required, secret | The key Redmine gives each user for programs that act as that user. incentru uses it to work with Redmine as that user. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, when the server certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_project_member` (Add a project member) | changes | Adds a user to a project with one or more roles. Nothing changes if they already are a member. |
| `add_to_group` (Add a user to a group) | changes | Adds a user to a group. Nothing changes if they are already in it. Needs an administrator. |
| `count_issues` (Count issues) | reads | Counts issues, in all projects or one: created between two days, closed between them and still closed, open now and overdue. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project, with an optional tracker, priority and assignee. |
| `create_user` (Create a user) | changes | Creates a Redmine user. A password is generated unless one is given. |
| `create_version` (Create a version) | changes | Creates a version (milestone) in a project, which its issues can then be planned for. |
| `delete_user` (Delete a user) | changes | Deletes a user. Their issues, comments and time stay, and Redmine shows them as made by Anonymous. Needs an administrator. |
| `find_user` (Find a user) | reads | Finds the user whose login or email is the one given. |
| `get_issue` (Get an issue) | reads | Reads one issue: title, text, status, tracker, priority, author and assignee. |
| `get_user` (Get a user) | reads | Reads one user account by its id: the name, login, email address and whether it is locked. Needs an administrator's API key. |
| `get_version` (Get a version) | reads | Reads one version (milestone): its name, project, status and due date. |
| `list_issues` (List issues) | reads | Lists open and closed issues the key can see, a page at a time, filtered by project, assignee, version, status, due date, age or time untouched. |
| `list_projects` (List projects) | reads | Lists the projects, a page at a time. |
| `list_users` (List users) | reads | Lists the user accounts, active, registered and locked, a page at a time. Needs an administrator's API key. |
| `list_versions` (List a project's versions) | reads | Lists the versions (milestones) a project's issues can be planned for, with status and due date, including ones shared by other projects. |
| `lock_user` (Lock a user) | changes | Locks a user so that they can no longer sign in. |
| `remove_from_group` (Remove a user from a group) | changes | Removes a user from a group. Nothing changes if they are not in it. Needs an administrator. |
| `remove_project_member` (Remove a project member) | changes | Removes a user from a project. Nothing changes if they are not a member. |
| `set_user_status` (Set an account's status) | changes | Makes an account active, locked, or waiting for an administrator's approval. Only an active account can sign in. |
| `unlock_user` (Unlock a user) | changes | Unlocks a locked user so that they can sign in again. |
| `update_issue` (Update an issue) | changes | Adds a note to an issue, or changes its status, priority or assignee. |
| `update_issues` (Update several issues) | changes | Changes up to 100 issues: assignee, status, project, version or a note. Those that did not take every change are listed under failed; notes are not checked. |
| `update_version` (Update a version) | changes | Renames a version or changes its description, due date or status. Closing it does not close its issues; "List issues" can show them by version. |
| `user_access` (See a user's access) | reads | Lists the groups a user is in and the projects they are a member of themselves, with their roles there. Roles that come from a group are left out. Needs an administrator. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `author`, `email`, `first_name`, `firstname`, `last_name`, `lastname`, `mail`, `name`, `person`
- identifier: `assigned_to_id`, `group_id`, `id`, `identifier`, `issue_id`, `login`, `next_offset`, `project`, `user_id`, `version_id`
- text: `description`, `error`, `subject`
- organisational: `added`, `admin`, `changed`, `closed`, `count`, `created_on`, `created`, `deleted`, `done_ratio`, `due_date`, `failed`, `found`, `groups`, `is_public`, `last_active`, `locked`, `more`, `must_change`, `open_now`, `opened`, `overdue`, `previous_status`, `priority`, `projects`, `removed`, `role`, `roles`, `sharing`, `status`, `tracker`, `updated_on`, `updated`, `version`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Redmine 7.0.4, live
- Redmine 6.1.7, live
- Redmine API REST, with fixtures, not live

The compatibility report of each release lists the results with their dates.
