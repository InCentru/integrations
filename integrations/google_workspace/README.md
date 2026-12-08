# Google Workspace

Google Workspace users, groups and organisational units: look up, create, suspend, move and change group members.

<!-- generated below: do not edit -->

<a id="google_workspace"></a>

## Reference

Google Workspace users, groups and organisational units: look up, create, suspend, move and change group members.

Key `google_workspace`, declarative module, version 1.1.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. In a Google Cloud project, create a service account and download a JSON key for it.
2. Turn on the Admin SDK API for that project and enable domain-wide delegation on the service account.
3. In the Admin console, under API controls, authorise the service account's client ID for the user, group, group member and organisational unit scopes of the Directory API.
4. Choose an administrator account for incentru to act as; it needs the user and group management privileges for the actions you use.
5. Give the key and the administrator's email in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `service_account_json` (Service account key) | text | secret | The JSON key file of a service account that has domain-wide delegation, pasted whole. |
| `subject` (Administrator to act as) | string |  | The email of the Google Workspace administrator the service account acts for. |
| `customer_id` (Customer ID) | string |  | The ID of your Google Workspace account, shown in the Admin console under Account settings. "my_customer" when empty. |
| `domain` (Domain) | string |  | Limits user and group lists to one domain of the account. All domains when empty. |
| `base_url` (API address) | url | advanced | Only to reach the Directory API through a proxy or a test server; https://admin.googleapis.com/admin/directory/v1 when empty. |
| `auth_url` (Token address) | url | advanced | Only for a key that names no token address (token_uri), to get tokens through a proxy or a test server; https://oauth2.googleapis.com/token when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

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

## Tested with

- Google Workspace API Directory v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
