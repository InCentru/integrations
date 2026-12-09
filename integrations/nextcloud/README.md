# Nextcloud

People and groups in Nextcloud: find, create, change, disable and delete accounts, and manage group membership.

<!-- generated below: do not edit -->

<a id="nextcloud"></a>

## Reference

People and groups in Nextcloud: find, create, change, disable and delete accounts, and manage group membership.

Key `nextcloud`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. Create a Nextcloud account for incentru and add it to the admin group, or make it a subadmin of the groups it should manage.
2. Signed in as that account, open Personal settings, Security, and create an app password.
3. Give the server address, the username and the app password in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Nextcloud server. |
| `username` (Admin username) | string |  | The username of an administrator account, or of a subadmin for the groups it manages. |
| `password` (App password) | string | secret | An app password for that account, made under Personal settings, Security, Devices and sessions. The account password also works. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Turn off only for a test server with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_group` (Add a person to a group) | changes | Adds an account to a group. |
| `create_group` (Create a group) | changes | Creates a group. |
| `create_user` (Create a person) | changes | Creates an account. Give a password, or an email address for Nextcloud to send a link to set one. |
| `delete_user` (Delete a person) | changes | Deletes an account and its files. |
| `disable_user` (Disable a person) | changes | Disables an account so the person cannot sign in. Their files are kept. |
| `enable_user` (Enable a person) | changes | Enables a disabled account. |
| `find_users` (Find people) | reads | Lists the accounts matching a search text, a page at a time. |
| `get_user` (Get a person) | reads | Reads one person's account: name, email, state, groups and last login. |
| `list_group_members` (List the members of a group) | reads | Lists the account ids in a group. |
| `list_groups` (List groups) | reads | Lists the groups matching a search text, a page at a time. |
| `remove_from_group` (Remove a person from a group) | changes | Removes an account from a group. |
| `update_user` (Change a person) | changes | Changes an account's display name, email address or storage quota. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `email`, `last_login`
- identifier: `group_id`, `groups`, `members`, `user_id`
- organisational: `added`, `deleted`, `found`, `next_offset`, `removed`
- holds text people outside an AI session can write

## Tested with

- Nextcloud 35.0.3, live
- Nextcloud 34.0.6, live
- Nextcloud API OCS Provisioning v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
