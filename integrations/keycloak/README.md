# Keycloak

Find, add, change and turn off Keycloak users, set passwords, and manage their groups and roles.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in, subgroups included. Groups that give administrator rights, through their own roles, a parent group or their name, are given only
when you tick that step. Roles given to the person directly stay as they are.

Keycloak gives the members of one group at a time, so with more than 500 groups Keycloak is left out of this task.

<!-- generated below: do not edit -->

<a id="keycloak"></a>

## Reference

Manage Keycloak users, passwords, groups and roles, see sessions and clients, sign people out and read failed sign-ins.

Key `keycloak`, declarative module, version 1.18.0, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. Fill in the server address and the realm, sign in to Keycloak as an administrator and open the page with the link by the Client ID field.
2. Type incentru as the Client ID and click Next. Turn on Client authentication and Service accounts roles, turn the other flows off, then click Next and Save.
3. Open the client's Service accounts roles tab and assign these realm-management roles: manage-users (accounts, passwords and groups), view-users, query-groups and view-realm (groups and roles), view-clients (clients, and which groups give administrator rights), view-events (failed sign-ins). Add manage-realm only to sync user federations.
4. Open the client's Credentials tab and copy the Client Secret.
5. Failed sign-ins are recorded only from the moment user events are on: Realm settings → Events.
6. Instead of a client you can give an admin user's username and password; then leave the client secret empty.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `server_url` (Server address) | url |  | The address you open Keycloak at, without /admin. Add the context path if Keycloak runs under one. |
| `realm` (Realm) | string |  | The realm whose users and groups incentru manages. Use its name as the realm list in the admin console shows it. |
| `auth_realm` (Sign-in realm) | string | advanced | The realm the client or admin user signs in to, when that is not the realm you manage (often master). Leave empty to use the realm above. |
| `client_id` (Client ID) | string |  | The client incentru signs in with. Use the client you made for incentru when you give a client secret; otherwise a public client such as admin-cli. Empty means admin-cli. |
| `client_secret` (Client secret) | string | secret | The secret of a client that has service accounts turned on. Use it instead of an admin username and password. |
| `username` (Admin username) | string |  | A user who may manage the realm. Only fill this in, with the password, if you are not using a client and its secret. |
| `password` (Admin password) | string | secret | The password of that admin user. Only needed together with the admin username. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | The PEM certificate of the authority that signed the server certificate, when it is not a public one. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `assign_realm_role` (Assign a realm role) | changes | Gives a user a realm role. |
| `client_users` (List who is signed in to a client) | reads | Lists who is signed in to a client (an app using Keycloak), with normal and offline sessions, in UTC. Needs view-clients. |
| `create_user` (Create a user) | changes | Creates a user in the realm and returns its id. Extra fields are merged into the record. |
| `delete_user` (Delete a user) | changes | Deletes a user and its data from the realm. This cannot be undone. |
| `disable_user` (Disable a user) | changes | Stops a user from signing in, keeping the account. |
| `enable_user` (Enable a user) | changes | Lets a user sign in again. |
| `failed_sign_ins` (List failed sign-ins) | reads | Lists failed sign-ins, newest first, in UTC. Recorded only with user events on; says if they are and for how long kept (none: for ever). Needs view-events. |
| `get_group` (Get a group) | reads | Reads one group's full record. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user is in a group, with the names of both. |
| `get_user` (Get a user) | reads | Reads one user's full record, with attributes. |
| `get_user_realm_role` (See if someone has a realm role) | reads | Says whether a user has a realm role, given directly or through another role or a group. |
| `group_add_member` (Add a user to a group) | changes | Makes a user a member of a group. Does nothing when the user already is one. |
| `group_remove_member` (Remove a user from a group) | changes | Removes a user from a group. Does nothing when the user is not a member. |
| `list_clients` (List clients) | reads | Lists the apps (clients) that sign people in through Keycloak, optionally by part of their client ID. Gives no secrets. Needs view-clients. |
| `list_group_members` (List the members of a group) | reads | Lists the users in one group, a page at a time. Returns a short row for each. |
| `list_groups` (List groups) | reads | Lists the realm's top-level groups, optionally matching a search text, and their subgroups when you ask for them. |
| `list_realm_roles` (List realm roles) | reads | Lists the roles defined in the realm. |
| `list_sessions` (List a person's sessions) | reads | Lists a person's sessions, normal and offline (which outlive the browser), with address, start and last use in UTC, and the apps (client IDs). |
| `list_user_federations` (List user federations) | reads | Lists the external user directories (such as LDAP) the realm is linked to. |
| `list_user_groups` (List a user's groups) | reads | Lists the groups a user is a direct member of, subgroups included, and whether each gives administrator rights through its own roles, its parent groups or its name. |
| `list_users` (List users) | reads | Lists the realm's users, optionally matching a search text or with their groups. Returns the full records and a short row for each. |
| `remove_realm_role` (Remove a realm role) | changes | Takes away a realm role that was given to a user directly. They keep it if they also have it through another role or a group. |
| `set_password` (Set a password) | changes | Sets a user's password, optionally to be changed at the next sign-in. |
| `sign_out_everywhere` (Sign someone out everywhere) | changes | Ends all of a person's sessions, offline ones too; issued access tokens work until they expire. Reports offline sessions it could not end. |
| `sync_federation` (Sync a user federation) | changes | Starts a synchronisation of users from a linked directory and returns Keycloak's result. |
| `update_user` (Update a user) | changes | Changes fields of a user. Fields not named stay as they are; attributes are merged. |

**Privacy defaults** on this connector's connections

- personal: `email`, `federations`, `firstname`, `group`, `groups`, `ip`, `lastname`, `name`, `result`, `role_name`, `roles`, `user`, `users`
- identifier: `federation_id`, `group_id`, `id`, `next_first`, `path`, `providerid`, `session_id`, `user_id`, `username`
- text: `description`, `note`
- organisational: `action`, `admin`, `apps`, `assigned`, `changed`, `client_id`, `client`, `count`, `deleted`, `direct`, `enabled`, `ended_offline`, `error`, `has`, `kept_days`, `label`, `last_used`, `member`, `must_change`, `offline_count`, `offline`, `protocol`, `reason`, `recording`, `removed`, `service_account`, `signed_out`, `started`, `time`, `type`
- recommended preset for new connections: `hide-people`

## Tested with

- Keycloak 26.8.2, live
- Keycloak 25.0.6, live
- Keycloak 24.0.5, live
- Keycloak API Admin REST, with fixtures, not live

The compatibility report of each release lists the results with their dates.
