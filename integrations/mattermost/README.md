# Mattermost

Mattermost chat: post messages, list channels, manage channel members and user accounts.

<!-- generated below: do not edit -->

<a id="mattermost"></a>

## Reference

Mattermost chat: post messages, list channels, manage channel members and user accounts.

Key `mattermost`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create a bot account for incentru under Integrations, Bot Accounts, or use a user.
2. For the user actions give it the system role that manages users; for posting and channel members, make it a member of those channels or give it a role that may manage them.
3. Create a personal access token for it and give the token and the server address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address people open Mattermost at, without /api. |
| `access_token` (Access token) | string | required, secret | A personal access token of a user or bot, made under the profile or in the integrations settings. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Turn off only for a test system with a self-signed certificate; on when empty. |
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
| `post_message` (Post a message) | changes | Posts a message to a channel, or as a reply in a thread. |
| `remove_from_channel` (Remove a user from a channel) | changes | Removes a user from a channel. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `email`, `first_name`, `last_name`, `name`
- identifier: `channel_id`, `id`, `post_id`, `user_id`, `username`
- text: `purpose`
- organisational: `added`, `deactivated`, `found`, `next_page`, `posted`, `removed`
- holds text people outside an AI session can write

## Tested with

- Mattermost 12.2.0, live
- Mattermost 12.1.1, live
- Mattermost API REST v4, with fixtures, not live

The compatibility report of each release lists the results with their dates.
