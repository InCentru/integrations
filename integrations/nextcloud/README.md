# Nextcloud

Manage Nextcloud accounts, groups, apps and your shares, and check the server, storage per person and folder sizes.

What it can't do: Nextcloud's API has no way to install app updates, so incentru tells you which apps have updates and you install them under Apps. Nextcloud shows each account only its own shares, even to an administrator: incentru lists and changes the shares of the account it connects with, and counts everyone's shares and public links.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in. The admin group is given only when you tick that step. Groups that come from a directory, such as LDAP, are left as they are:
change them there. When incentru signs in as a group administrator, Nextcloud doesn't tell it which groups those are and refuses the
change itself.

<!-- generated below: do not edit -->

<a id="nextcloud"></a>

## Reference

Manage Nextcloud accounts, groups, apps and your shares, and check the server, storage per person and folder sizes.

Key `nextcloud`, declarative module, version 1.15.0, published by incentru. Capabilities: test.

**Setup**

1. To read, check and share files: sign in to Nextcloud with the button and approve incentru.
2. To also change people, groups and apps: make a Nextcloud account for incentru with a long password and without two-factor sign-in, then type its username and password. Nextcloud doesn't let an app password make these changes.
3. The account must be in the admin group. A subadmin can manage only the people of its own groups.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Nextcloud at in your browser, without anything after the host name. |
| `username` (Username) | string |  | The username of an administrator account, or of a subadmin for the groups it manages. incentru acts as this account. |
| `password` (Password) | string | secret | The account's own password lets incentru do everything the account may do, but Nextcloud refuses it when two-factor sign-in is on. An app password works with two-factor sign-in too, and can read everything and share files, but Nextcloud doesn't let it change people, groups or apps. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_group` (Add a person to a group) | changes | Adds an account to a group. |
| `create_group` (Create a group) | changes | Creates a group. |
| `create_share_link` (Make a public link) | changes | Makes a read-only public link to a file or folder of the connection's account, optionally with a password and a last day. Anyone with the link can open it. |
| `create_user` (Create a person) | changes | Creates an account. Give a password, or an email address for Nextcloud to send a link to set one. |
| `delete_user` (Delete a person) | changes | Deletes an account and its files. |
| `disable_app` (Turn an app off) | changes | Turns an app off for everyone; its data and settings stay. |
| `disable_user` (Disable a person) | changes | Disables an account so the person cannot sign in. Their files are kept. |
| `enable_app` (Turn an app on) | changes | Turns an installed app on for everyone. An app that is not installed is downloaded from the Nextcloud app store first. |
| `enable_user` (Enable a person) | changes | Enables a disabled account. |
| `find_users` (Find people) | reads | Lists the accounts matching a search text, a page at a time. |
| `get_app` (See if an app is on) | reads | Says whether an app is installed and on, and for which groups when it is not on for everyone. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a person is in a group, with their name. |
| `get_share` (Read a share) | reads | Gives one share of the connection's account. |
| `get_user` (Get a person) | reads | Reads one person's account: name, email, state, groups and last login. |
| `list_apps` (List apps) | reads | Lists installed apps and whether each is on. Nextcloud's API cannot update apps: "Check the server" shows which have updates; an administrator installs them. |
| `list_changeable_groups` (See which groups can be changed) | reads | Lists every group and says whether people can be added to it and taken out. A group that comes from a directory, such as LDAP, is changed only there. |
| `list_folder` (List a folder) | reads | Lists the files and folders in a folder of the connection's account, with their sizes (a folder's size includes everything in it). |
| `list_group_members` (List the members of a group) | reads | Lists the account ids in a group. |
| `list_groups` (List groups) | reads | Lists the groups matching a search text, a page at a time. |
| `list_shares` (List my shares) | reads | Lists what the connection's account shares, or what is shared with it. Nextcloud shows nobody else's shares, even to an admin; "Check the server" counts them. |
| `quota_usage` (Check storage per person) | reads | Gives each person's storage use and quota, if any, largest first. Looks at the first accounts in Nextcloud's order (200 by default) and says if there are more. |
| `remove_from_group` (Remove a person from a group) | changes | Removes an account from a group. |
| `remove_share` (Stop sharing) | changes | Removes a share: the people or the link lose access. The file or folder itself stays. |
| `restore_app` (Set an app on or off) | changes | Turns an installed app on for everyone, or off. Nextcloud lets no program limit an app to groups. |
| `server_status` (Check the server) | reads | Gives version and available update, free disk space, accounts and activity, files and shares (public links included), and app updates. Needs the Monitoring app. |
| `set_share_expiry` (Change when a share ends) | changes | Sets or removes the last day a share works. Nextcloud's sharing settings may require a last day for public links. |
| `update_user` (Change a person) | changes | Changes an account's display name, email address or storage quota. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `email`, `last_login`, `shared_with_name`
- identifier: `group_id`, `groups`, `link`, `members`, `owner`, `share_id`, `shared_with`, `user_id`
- text: `name`, `path`
- organisational: `accounts`, `active_last_day`, `active_last_month`, `added`, `app`, `apps_installed`, `apps_with_updates`, `apps`, `can_add`, `can_edit`, `can_remove`, `changed`, `content_type`, `count`, `created`, `database`, `deleted`, `disabled_accounts`, `disabled_count`, `enabled_count`, `enabled`, `entries`, `expires`, `files`, `folder_size_mb`, `found`, `free_space_gb`, `installed`, `is_folder`, `item_type`, `kind`, `known`, `link_protected`, `member`, `modified`, `more`, `next_offset`, `only_groups`, `people`, `percent`, `php_version`, `previous_groups`, `previous_state`, `public_links`, `quota_gb`, `removed`, `shares`, `size_mb`, `state`, `unprotected_public_links`, `update_available`, `updated`, `used_gb`, `version`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Nextcloud 35.0.3, live
- Nextcloud 34.0.6, live
- Nextcloud API OCS Provisioning v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
