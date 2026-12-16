# Redmine

Create and update Redmine issues, manage users and who is in each project, and list projects.

<!-- generated below: do not edit -->

<a id="redmine"></a>

## Reference

Create and update Redmine issues, manage users and who is in each project, and list projects.

Key `redmine`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Redmine as an administrator and open Administration → Settings → API. Tick Enable REST web service and click Save.
2. Create a Redmine user for incentru under Administration → Users. Make it an administrator if incentru should manage users; otherwise add it as a member of the projects it works in.
3. Sign in as that user and open My account.
4. In the right-hand column, under API access key, click Show and copy the key.
5. Paste the key here with your server's address.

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
| `add_project_member` (Add a project member) | changes | Adds a user to a project with a role. Nothing changes if they already are a member. |
| `create_issue` (Create an issue) | changes | Creates an issue in a project, with an optional tracker, priority and assignee. |
| `create_user` (Create a user) | changes | Creates a Redmine user. A password is generated unless one is given. |
| `find_user` (Find a user) | reads | Finds the user whose login or email is the one given. |
| `get_issue` (Get an issue) | reads | Reads one issue: title, text, status, tracker, priority, author and assignee. |
| `list_issues` (List issues) | reads | Lists the issues of every project the key can see, open and closed, a page at a time. |
| `list_projects` (List projects) | reads | Lists the projects, a page at a time. |
| `lock_user` (Lock a user) | changes | Locks a user so that they can no longer sign in. |
| `remove_project_member` (Remove a project member) | changes | Removes a user from a project. Nothing changes if they are not a member. |
| `unlock_user` (Unlock a user) | changes | Unlocks a locked user so that they can sign in again. |
| `update_issue` (Update an issue) | changes | Adds a note to an issue, or changes its status, priority or assignee. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `author`, `email`, `first_name`, `last_name`, `name`
- identifier: `id`, `identifier`, `issue_id`, `login`, `next_offset`, `project`, `user_id`
- text: `description`, `subject`
- organisational: `added`, `closed`, `created_on`, `done_ratio`, `found`, `is_public`, `priority`, `removed`, `role`, `status`, `tracker`, `updated_on`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- Redmine 7.0.4, live
- Redmine 6.1.7, live
- Redmine API REST, with fixtures, not live

The compatibility report of each release lists the results with their dates.
