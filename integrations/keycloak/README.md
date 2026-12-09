# Keycloak

Keycloak users, groups, realm roles and user federation: find, create, change, disable, set passwords, manage membership.

<!-- generated below: do not edit -->

<a id="keycloak"></a>

## Reference

Keycloak users, groups, realm roles and user federation: find, create, change, disable, set passwords, manage membership.

Key `keycloak`, declarative module, version 1.0.2, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. Preferred: in the realm, create a client for incentru with Client authentication and Service accounts roles turned on.
2. Under the client's Service account roles, add the realm-management roles manage-users and view-users; add query-groups and view-realm if the actions need to list groups and roles.
3. Copy the client ID and the secret from the Credentials tab into the connection. Alternatively use an admin user and password.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `server_url` (Server address) | url |  | The address people open Keycloak at, without the /admin path. Add the context path if Keycloak runs under one. |
| `realm` (Realm) | string |  | The realm whose users and groups the actions manage: its name in the realm list. |
| `auth_realm` (Sign-in realm) | string | advanced | The realm the account or client signs in to, when it is not the managed realm (often master); the managed realm when empty. |
| `client_id` (Client ID) | string |  | The client used to sign in: the service account client when there is a client secret, otherwise a public client such as admin-cli. admin-cli when empty. |
| `client_secret` (Client secret) | string | secret | The secret of a client with service accounts enabled, from the client Credentials tab. Use it instead of a username and password. |
| `username` (Admin username) | string |  | A user that may manage the realm, when signing in as a user instead of with a client secret. |
| `password` (Admin password) | string | secret | The password of that user. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Turn off only for a test system with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | The PEM certificate of the authority that signed the server certificate, when it is not a public one. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `assign_realm_role` (Assign a realm role) | changes | Gives a user a realm role. |
| `create_user` (Create a user) | changes | Creates a user in the realm and returns its id. Extra fields are merged into the record. |
| `delete_user` (Delete a user) | changes | Deletes a user and its data from the realm. This cannot be undone. |
| `disable_user` (Disable a user) | changes | Stops a user from signing in, keeping the account. |
| `enable_user` (Enable a user) | changes | Lets a user sign in again. |
| `get_group` (Get a group) | reads | Reads one group's full record. |
| `get_user` (Get a user) | reads | Reads one user's full record, with attributes. |
| `group_add_member` (Add a user to a group) | changes | Makes a user a member of a group. Does nothing when the user already is one. |
| `group_remove_member` (Remove a user from a group) | changes | Removes a user from a group. Does nothing when the user is not a member. |
| `list_groups` (List groups) | reads | Lists the realm's top-level groups, optionally matching a search text. |
| `list_realm_roles` (List realm roles) | reads | Lists the roles defined in the realm. |
| `list_user_federations` (List user federations) | reads | Lists the external user directories (such as LDAP) the realm is linked to. |
| `list_users` (List users) | reads | Lists the realm's users, optionally matching a search text, fetching as many pages as max needs, optionally with each user's groups. Returns the full records and a short row for each. |
| `remove_realm_role` (Remove a realm role) | changes | Takes a realm role away from a user. |
| `set_password` (Set a password) | changes | Sets a user's password, optionally to be changed at the next sign-in. |
| `sync_federation` (Sync a user federation) | changes | Starts a synchronisation of users from a linked directory and returns Keycloak's result. |
| `update_user` (Update a user) | changes | Changes fields of a user. Fields not named stay as they are; attributes are merged. |

**Privacy defaults** on this connector's connections

- personal: `email`, `federations`, `firstname`, `group`, `groups`, `lastname`, `name`, `result`, `role_name`, `roles`, `user`, `users`
- identifier: `federation_id`, `group_id`, `id`, `path`, `providerid`, `user_id`, `username`
- organisational: `action`, `assigned`, `changed`, `deleted`, `removed`

## Tested with

- Keycloak 26.8.2, live
- Keycloak 25.0.6, live
- Keycloak 24.0.5, live
- Keycloak API Admin REST, with fixtures, not live

The compatibility report of each release lists the results with their dates.
