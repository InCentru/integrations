# Nextcloud

Find, add, change, turn off and delete Nextcloud accounts, and manage who is in which group.

<!-- generated below: do not edit -->

<a id="nextcloud"></a>

## Reference

Find, add, change, turn off and delete Nextcloud accounts, and manage who is in which group.

Key `nextcloud`, declarative module, version 1.2.0, published by incentru. Capabilities: test.

**Setup**

1. Create a Nextcloud account for incentru and add it to the admin group, or make it a subadmin of the groups it should manage.
2. Sign in as that account, click the profile picture at the top right and open Personal settings → Security.
3. At the bottom of the list of devices and sessions, type incentru as the app name and click Create new app password.
4. Copy the password straight away, because Nextcloud shows it only once. Paste it here with the username and your server's address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Nextcloud at in your browser, without anything after the host name. |
| `username` (Username) | string |  | The username of an administrator account, or of a subadmin for the groups it manages. incentru acts as this account. |
| `password` (App password) | string | secret | A password Nextcloud makes for incentru, separate from the account password. You can remove it later under the same Security page. The account password also works, but does not if two-factor sign-in is on. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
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
- recommended preset for new connections: `hide-people`

## Tested with

- Nextcloud 35.0.3, live
- Nextcloud 34.0.6, live
- Nextcloud API OCS Provisioning v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
