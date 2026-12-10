# Google Workspace

Find, add and suspend people in Google Workspace, move them between organisational units and change their groups.

<!-- generated below: do not edit -->

<a id="google_workspace"></a>

## Reference

Find, add and suspend people in Google Workspace, move them between organisational units and change their groups.

Key `google_workspace`, declarative module, version 1.4.1, published by incentru. Capabilities: test, discover, search.

**Setup**

1. In the Google Cloud console, choose or create a project, then open IAM & Admin → Service Accounts → Create service account.
2. Open the service account, go to Keys → Add key → Create new key → JSON, and save the file. Turn on the Admin SDK API for the project.
3. On the service account, find its client ID (under Show advanced settings, Domain-wide delegation) and note it.
4. Sign in to the Google Admin console as a super administrator. Open Security → Access and data control → API controls → Manage Domain Wide Delegation → Add new. Paste the client ID and the Directory API scopes for users, groups, group members and organisational units.
5. Choose an administrator account for incentru to act as. It needs the user and group management privileges for the actions you use.
6. Paste the key and the administrator's email address here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `service_account_json` (Service account key) | text | secret | The JSON key file of a service account that has domain-wide delegation. Open the file and paste all of it. |
| `subject` (Administrator to act as) | string |  | The email address of the Google Workspace administrator the service account acts for. |
| `customer_id` (Customer ID) | string |  | The ID of your Google Workspace account. Leave it as my_customer to use the account of the administrator above. |
| `domain` (Domain) | string |  | Limits user and group lists to one domain of the account. Empty means all domains. |
| `base_url` (Directory address) | url | advanced | Only to reach the Google Workspace directory through a proxy or a test server. Leave as it is otherwise. |
| `auth_url` (Token address) | url | advanced | Only for a key that names no token address (token_uri), to get tokens through a proxy or a test server. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `create_user` (Create a user) | changes | Creates a user with a name and an optional initial password. |
| `delete_user` (Delete a user) | changes | Deletes a user; Google keeps the account recoverable for a limited time. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_user` (Get a user) | reads | Reads one user's full record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group; does nothing if they are already a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_groups` (List groups) | reads | Lists the groups of the account or domain, or the groups one user belongs to. |
| `list_org_units` (List organisational units) | reads | Lists the organisational units of the account. |
| `list_users` (List users) | reads | Lists the users of the account or domain, optionally narrowed by a search query or an organisational unit. |
| `move_user` (Move a user) | changes | Moves a user to another organisational unit. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so they can no longer sign in. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_page_token`
- personal: `email`, `familyname`, `fullname`, `givenname`, `group`, `groups`, `lastlogintime`, `name`, `primaryemail`, `user`, `users`
- identifier: `group_key`, `id`, `member_key`, `org_unit_path`, `org_units`, `orgunitpath`, `user_key`
- organisational: `changed`, `deleted`, `directmemberscount`, `isadmin`, `moved`, `suspended`
- recommended preset for new connections: `hide-people`

## Tested with

- Google Workspace API Directory v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
