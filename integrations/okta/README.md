# Okta

Find, add, change, suspend and delete people in Okta, reset passwords, and manage group members.

<!-- generated below: do not edit -->

<a id="okta"></a>

## Reference

Find, add, change, suspend and delete people in Okta, reset passwords, and manage group members.

Key `okta`, declarative module, version 1.4.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. Sign in to the Okta Admin Console as an administrator.
2. Either make an API token: Security → API → Tokens → Create token. The token acts with the rights of the administrator who made it, so that administrator needs a role that can manage users and groups, such as a group administrator for the groups concerned.
3. Or make an app: Applications → Applications → Create App Integration → API Services. Under Admin Roles give it a role that can manage users and groups, then open the Okta API Scopes tab and grant okta.users.read, okta.users.manage, okta.groups.read and okta.groups.manage.
4. Paste your Okta address and either the token or the app's client ID and client secret here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `org_url` (Okta address) | url | required | The address of your Okta organisation, such as https://example.okta.com. Use the address without -admin in it. |
| `api_token` (API token) | string | secret | A token made in the Okta Admin Console. It acts with the rights of the administrator who made it. Use it, or the app client ID and secret below. |
| `client_id` (Client ID) | string |  | The client ID of an API Services app in Okta. Use it with the client secret instead of an API token. |
| `client_secret` (Client secret) | string | secret | The client secret of the same app. |
| `scopes` (Scopes) | string | advanced | The permissions requested for the app, separated by spaces. Leave as it is unless you granted the app different Okta API scopes. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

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
| `list_group_members` (List the members of a group) | reads | Lists the people in one Okta group. Returns a page and a cursor for the next one. |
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
- recommended preset for new connections: `hide-people`

## Tested with

- Okta API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
