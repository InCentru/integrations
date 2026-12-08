# Okta

Okta accounts and groups: find, create, change, suspend and delete users, reset passwords, and manage group members.

<!-- generated below: do not edit -->

<a id="okta"></a>

## Reference

Okta accounts and groups: find, create, change, suspend and delete users, reset passwords, and manage group members.

Key `okta`, declarative module, version 1.0.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. In the Okta admin console, create an API token under Security, API, Tokens, or an API services app with a client secret.
2. Use an administrator role that can manage users and groups, such as a group administrator for the groups concerned.
3. For an app, grant the scopes okta.users.read, okta.users.manage, okta.groups.read and okta.groups.manage.
4. Give the Okta address and either the token or the client ID and secret in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `org_url` (Okta address) | url | required | The address of your Okta organisation, such as https://example.okta.com. |
| `api_token` (API token) | string | secret | An API token created in the Okta admin console under Security, API, Tokens. Use this or the app credentials below. |
| `client_id` (Client ID) | string |  | The client ID of an API services app in Okta. Use with the client secret instead of an API token. |
| `client_secret` (Client secret) | string | secret | The client secret of the same app. |
| `scopes` (Scopes) | string | advanced | The scopes requested for the app, separated by spaces; okta.users.manage okta.groups.manage okta.users.read okta.groups.read when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `activate_user` (Activate a user) | changes | Activates a user without sending an email. |
| `create_user` (Create a user) | changes | Creates a user, optionally with a password, and activates it unless told not to. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user without sending an email. |
| `delete_user` (Delete a user) | changes | Deactivates a user if needed and deletes it permanently. |
| `get_group` (Get a group) | reads | Reads one group's full Okta record. |
| `get_user` (Get a user) | reads | Reads one user's full Okta record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; it is not an error when the user is not a member. |
| `list_groups` (List groups) | reads | Lists Okta groups, optionally matching a search text. Returns a page and a cursor for the next one. |
| `list_users` (List users) | reads | Lists Okta users, optionally filtered by an Okta expression or a search text, fetching as many pages as the limit needs, optionally with each user's groups. Returns the users and a cursor to continue from. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `suspend_user` (Suspend a user) | changes | Suspends a user, who then cannot sign in until unsuspended. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_user` (Update a user) | changes | Changes profile attributes of a user. |

**Privacy defaults** on this connector's connections

- personal: `email`, `firstname`, `lastname`, `name`, `user`, `users`
- identifier: `group_id`, `id`, `login`, `next_after`, `user_id`
- text: `group`, `groups`
- organisational: `activated`, `changed`, `created`, `deactivated`, `deleted`, `suspended`

## Tested with

- Okta API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
