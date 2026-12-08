# Entra ID

Microsoft Entra ID users, groups and licences: look up, create, enable, disable, change group members and assign licences.

<!-- generated below: do not edit -->

<a id="entra_id"></a>

## Reference

Microsoft Entra ID users, groups and licences: look up, create, enable, disable, change group members and assign licences.

Key `entra_id`, declarative module, version 1.0.0, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. In the Entra admin center, register an application for incentru and note its tenant ID and application ID.
2. Under Certificates and secrets, add a client secret and copy its value.
3. Under API permissions, add Microsoft Graph application permissions: User.ReadWrite.All for the user actions, Group.ReadWrite.All for groups, and Organization.Read.All for licences.
4. Grant admin consent for those permissions. Resetting passwords or disabling administrators needs a directory role for the application too.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `tenant_id` (Tenant ID) | string |  | The directory (tenant) ID, shown on the app registration's overview page. |
| `client_id` (Application (client) ID) | string |  | The application ID of the app registration incentru signs in as. |
| `client_secret` (Client secret) | string | secret | A client secret of the app registration, made under Certificates and secrets. Copy its value, not its ID. |
| `authority_host` (Sign-in address) | url | advanced | Only for a national or sovereign cloud; the public cloud's sign-in address when empty. |
| `graph_base` (Graph API address) | url | advanced | Only for a national or sovereign cloud; the public cloud's Microsoft Graph v1.0 address when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `assign_license` (Assign a licence) | changes | Gives a user a licence plan. |
| `create_user` (Create a user) | changes | Creates a user with an initial password. |
| `delete_user` (Delete a user) | changes | Deletes a user; Entra ID keeps it recoverable for a limited time. |
| `disable_user` (Disable a user) | changes | Stops a user from signing in. |
| `enable_user` (Enable a user) | changes | Lets a user sign in. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_user` (Get a user) | reads | Reads one user's record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_groups` (List groups) | reads | Lists groups, optionally those whose name or mail starts with a text or match an OData filter. |
| `list_licenses` (List licences) | reads | Lists the licence plans the tenant has, with how many are in use. |
| `list_users` (List users) | reads | Lists users, optionally those whose name or address starts with a text or match an OData filter. |
| `remove_license` (Remove a licence) | changes | Takes a licence plan from a user. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_link`
- personal: `displayname`, `group`, `groups`, `jobtitle`, `mail`, `user`, `userprincipalname`, `users`
- identifier: `group_id`, `id`, `sku_id`, `skuid`, `skupartnumber`, `skus`, `user_id`
- organisational: `accountenabled`, `assigned`, `changed`, `consumed`, `deleted`, `removed`

## Tested with

- Entra ID API Graph v1.0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
