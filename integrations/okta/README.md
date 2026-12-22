# Okta

Find, add, change, suspend and delete people in Okta, reset passwords, and manage group members.

<!-- generated below: do not edit -->

<a id="okta"></a>

## Reference

Manage Okta people, groups and app access, reset passwords, sign people out and read failed sign-ins.

Key `okta`, declarative module, version 1.11.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. Sign in to the Okta Admin Console as an administrator.
2. Either make an API token: Security → API → Tokens → Create token. The token acts with the rights of the administrator who made it, so that administrator needs a role that can manage users and groups, such as a group administrator for the groups concerned.
3. Or make an app: Applications → Applications → Create App Integration → API Services. Under Admin Roles give it a role that can manage users and groups, then open the Okta API Scopes tab and grant okta.users.read, okta.users.manage, okta.groups.read and okta.groups.manage.
4. Optional, only for failed sign-ins, app access and the list of apps: on the app's Okta API Scopes tab also grant okta.logs.read, okta.apps.read and okta.apps.manage. The other actions do not ask for them. An API token needs no scopes, but its administrator needs a role that can read the System Log and manage apps.
5. Paste your Okta address and either the token or the app's client ID and client secret here.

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
| `app_users` (List who has an app) | reads | Lists the people who have access to an Okta app, and whether each has it directly or through a group. An app signs in with the okta.apps.read scope, which must be granted on its Okta API Scopes tab. |
| `assign_to_app` (Give someone an app) | changes | Gives a person direct access to an Okta app. Nothing changes when they already have it, directly or through a group. An app signs in with the okta.apps.read and okta.apps.manage scopes, which must be granted on its Okta API Scopes tab. |
| `create_user` (Create a user) | changes | Creates a user, optionally with a password, and activates it unless told not to. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user without sending an email. |
| `delete_user` (Delete a user) | changes | Deactivates a user if needed and deletes it permanently. |
| `failed_sign_ins` (List failed sign-ins) | reads | Lists failed Okta sign-ins, from wrong passwords and failed MFA, newest first, from the System Log. Without since, Okta covers the 7 days before until, or before now; the System Log keeps 90 days. Dates are UTC and both bounds are included. An app signs in with the okta.logs.read scope, which must be granted on its Okta API Scopes tab. |
| `get_app` (Get an app) | reads | Reads an Okta app and, given a person, whether they have access to it, directly or through a group. An app signs in with the okta.apps.read scope, which must be granted on its Okta API Scopes tab. |
| `get_group` (Get a group) | reads | Reads one group's full Okta record. |
| `get_user` (Get a user) | reads | Reads one user's full Okta record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. Does nothing when the user already is a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; it is not an error when the user is not a member. |
| `list_apps` (List apps) | reads | Lists the apps in Okta, active and inactive, optionally only those whose name starts with a text. An app signs in with the okta.apps.read scope, which must be granted on its Okta API Scopes tab. |
| `list_group_members` (List the members of a group) | reads | Lists the people in one Okta group. Returns a page and a cursor for the next one. |
| `list_groups` (List groups) | reads | Lists Okta groups, optionally matching a search text. Returns a page and a cursor for the next one. |
| `list_users` (List users) | reads | Lists Okta users, optionally filtered by an Okta expression or a search text, fetching as many pages as the limit needs, optionally with each user's groups. Returns the users and a cursor to continue from. |
| `person_apps` (List a person's apps) | reads | Lists the apps on a person's Okta dashboard, including those given through a group. Apps hidden from the dashboard are not listed. |
| `remove_from_app` (Take away someone's app) | changes | Takes away a person's direct access to an Okta app. Okta deletes their profile in the app for good; when the app has provisioning on, it may also deactivate or delete their account there. Giving the app again starts a new profile. It is not an error when they have no access; access through a group is not changed. An app signs in with the okta.apps.read and okta.apps.manage scopes, which must be granted on its Okta API Scopes tab. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `sign_out_everywhere` (Sign someone out everywhere) | changes | Ends all of a person's Okta sessions, revokes the OAuth tokens Okta issued for them and forgets their remembered devices, so Okta asks for MFA again at the next sign-in. An app that checks its own access tokens accepts them until they expire. |
| `suspend_user` (Suspend a user) | changes | Suspends a user, who then cannot sign in until unsuspended. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_user` (Update a user) | changes | Changes profile attributes of a user. |

**Privacy defaults** on this connector's connections

- personal: `city`, `country`, `email`, `firstname`, `ip`, `lastlogin`, `lastname`, `name`, `user`, `users`
- identifier: `app_id`, `group_id`, `id`, `login`, `next_after`, `user_id`
- text: `client`, `group`, `groups`, `reason`
- organisational: `activated`, `changed`, `created`, `deactivated`, `deleted`, `how`, `integration`, `kind`, `label`, `sign_on`, `signed_out`, `suspended`, `time`
- recommended preset for new connections: `hide-people`

## Tested with

- Okta API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
