# Okta

Find, add, change, suspend and delete people in Okta, reset passwords, and manage group members.

<!-- generated below: do not edit -->

<a id="okta"></a>

## Reference

Manage Okta people, groups and app access, reset passwords, sign people out and read failed sign-ins.

Key `okta`, declarative module, version 1.17.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. Sign in to the Okta Admin Console as an administrator, and choose one of the two ways below. An app is safer: it gets only what you grant.
2. An app: Applications → Applications → Create App Integration → API Services. Under Admin Roles give it a role that can manage users and groups. On the Okta API Scopes tab a super administrator grants okta.users.read and okta.users.manage (people), okta.groups.read and okta.groups.manage (groups).
3. Only if you want them, also grant okta.logs.read (failed sign-ins), okta.apps.read and okta.apps.manage (apps and who may use them), and okta.roles.read (to see which groups give administrator rights when a new person gets the groups of a colleague). Then copy the Client ID and secret from the General tab.
4. Or an API token: Security → API → Tokens → Create token. It needs no scopes, but it can do everything the administrator who made it can, so make it as an administrator with only the roles incentru needs.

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
| `app_users` (List who has an app) | reads | Lists the people who have access to an app, and whether each has it directly or through a group. Needs okta.apps.read. |
| `assign_to_app` (Give someone an app) | changes | Gives a person direct access to an app. Nothing changes when they already have it, directly or through a group. Needs okta.apps.manage. |
| `create_user` (Create a user) | changes | Creates a user, optionally with a password, and activates it unless told not to. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user without sending an email. |
| `delete_user` (Delete a user) | changes | Deactivates a user if needed and deletes it permanently. |
| `failed_sign_ins` (List failed sign-ins) | reads | Lists failed sign-ins (wrong password or MFA), newest first, from Okta's 90-day log. Dates are UTC. Needs okta.logs.read. |
| `get_app` (Get an app) | reads | Reads an app and, given a person, whether they have access to it, directly or through a group. Needs okta.apps.read. |
| `get_group` (Get a group) | reads | Reads one group's full Okta record. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user is in a group, with the names of both. |
| `get_user` (Get a user) | reads | Reads one user's full Okta record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. Does nothing when the user already is a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; it is not an error when the user is not a member. If a group rule added them, the rule leaves them out from then on. |
| `list_apps` (List apps) | reads | Lists the apps in Okta, active and inactive, optionally only those whose name starts with a text. Needs okta.apps.read. |
| `list_group_members` (List the members of a group) | reads | Lists the people in one Okta group. Returns a page and a cursor for the next one. |
| `list_groups` (List groups) | reads | Lists Okta groups, optionally matching a search text. Returns a page and a cursor for the next one. |
| `list_user_groups` (List a user's groups) | reads | Lists the groups a user is in. can_add is false for groups Okta or an app fills. admin says that the group holds administrator roles; it is empty for groups Okta or an app fills, which are not looked up. It needs the scope okta.roles.read, or a token of an administrator who can see roles. |
| `list_users` (List users) | reads | Lists users, found by search text or an Okta filter, optionally with their groups. Returns the users and a cursor to continue from. |
| `person_apps` (List a person's apps) | reads | Lists the apps on a person's Okta dashboard, including those given through a group. Apps hidden from the dashboard are not listed. |
| `remove_from_app` (Take away someone's app) | changes | Removes direct access to an app and deletes the person's profile in it for good (with provisioning, maybe the account too). Needs okta.apps.manage. |
| `restore_user_status` (Bring back a deactivated user) | changes | Activates a deactivated user without sending an email, and suspends them again if they were suspended before. Without a password, Okta may leave them waiting for activation; the answer gives the status they ended with. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `sign_out_everywhere` (Sign someone out everywhere) | changes | Ends all of a person's sessions, revokes their tokens and forgets devices, so MFA is asked again. Apps checking tokens themselves accept them until expiry. |
| `suspend_user` (Suspend a user) | changes | Suspends a user, who then cannot sign in until unsuspended. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_user` (Update a user) | changes | Changes profile attributes of a user. |

**Privacy defaults** on this connector's connections

- personal: `city`, `country`, `email`, `firstname`, `ip`, `lastlogin`, `lastname`, `name`, `user`, `users`
- identifier: `app_id`, `group_id`, `id`, `login`, `next_after`, `user_id`, `username`
- text: `client`, `group`, `groups`, `reason`
- organisational: `activated`, `admin`, `can_add`, `changed`, `created`, `deactivated`, `deleted`, `how`, `integration`, `kind`, `label`, `member`, `must_change`, `previous_status`, `sign_on`, `signed_out`, `status`, `suspended`, `time`
- recommended preset for new connections: `hide-people`

## Tested with

- Okta API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
