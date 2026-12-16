# Mattermost

Post messages in Mattermost, see channels, add or remove channel members, and manage user accounts.

<!-- generated below: do not edit -->

<a id="mattermost"></a>

## Reference

Post messages in Mattermost, see channels, add or remove channel members, and manage user accounts.

Key `mattermost`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Ask a Mattermost system administrator to open System Console → Integrations → Integration Management and turn on personal access tokens. To use a bot account, they also open System Console → Integrations → Bot Accounts and turn on Enable Bot Account Creation.
2. Choose the account incentru acts as: a bot account (Product menu → Integrations → Bot Accounts → Add Bot Account), or a user you made for incentru.
3. For actions on users, give the account the System Admin role. For posting and reading channels, add it to those channels, or give it the post:channels or post:all role.
4. If you use a user rather than a bot, a system administrator opens System Console → User Management → Users, picks the user, chooses Manage Roles and ticks Allow this account to generate personal access tokens.
5. Create the token: signed in as that user, open Profile → Security → Personal Access Tokens → Create Token, type incentru as the description and click Save. A bot account shows its token when you create it.
6. Copy the token straight away, because Mattermost shows it only once. Paste it here with your server's address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Mattermost at in your browser, without anything after the host name. |
| `access_token` (Personal access token) | string | required, secret | A token Mattermost makes for a user or a bot account. incentru acts as that account, with its rights. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | The PEM certificate of the authority that signed the server certificate, when it is not a public one. |

**Actions**

| Action | | What it does |
|---|---|---|
| `activate_user` (Activate a user) | changes | Lets a deactivated user sign in again. |
| `add_to_channel` (Add a user to a channel) | changes | Makes a user a member of a channel. |
| `create_user` (Create a user) | changes | Creates a user account. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user so they cannot sign in. Their posts stay. |
| `find_user_by_email` (Find a user by email) | reads | Finds the user with the email address given. |
| `list_channels` (List channels) | reads | Lists a team's public channels, a page at a time. |
| `list_team_channels` (List channels of every team) | reads | Lists the public channels of every team the account belongs to, all pages. |
| `list_users` (List users) | reads | Lists the users on the server, a page at a time. |
| `post_message` (Post a message) | changes | Posts a message to a channel, or as a reply in a thread. |
| `remove_from_channel` (Remove a user from a channel) | changes | Removes a user from a channel. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `email`, `first_name`, `last_name`, `name`
- identifier: `channel_id`, `id`, `post_id`, `team_id`, `user_id`, `username`
- text: `purpose`
- organisational: `added`, `create_at`, `deactivated`, `delete_at`, `found`, `next_page`, `posted`, `removed`, `roles`, `team`, `type`, `update_at`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Mattermost 12.2.0, live
- Mattermost 12.1.1, live
- Mattermost API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
