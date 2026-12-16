# Slack

Send Slack messages, find people by email, and create channels and change who is in them.

<!-- generated below: do not edit -->

<a id="slack"></a>

## Reference

Send Slack messages, find people by email, and create channels and change who is in them.

Key `slack`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Open your Slack apps and create an app for your workspace (Create New App → From scratch).
2. Open OAuth & Permissions → Scopes → Bot Token Scopes → Add an OAuth Scope. Add chat:write to send messages, users:read.email to find people, channels:read (and groups:read for private channels) to list channels, and channels:manage (groups:write for private channels) to create channels and change members.
3. Click Install to Workspace (Reinstall after any change to the scopes) and allow it.
4. Copy the Bot User OAuth Token from OAuth & Permissions and paste it here.
5. In Slack, invite the bot to the channels it should post in or manage.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `bot_token` (Bot User OAuth Token) | string | required, secret | The token Slack gives your app's bot when you install the app. It starts with xoxb-. |
| `base_url` (API address) | url | advanced | Only when Slack gives your workspace another address for its API. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `create_channel` (Create a channel) | changes | Creates a public or private channel. |
| `find_user_by_email` (Find a user by email) | reads | Finds the workspace member with an email address. |
| `invite_to_channel` (Invite to a channel) | changes | Adds a user to a channel. |
| `list_channels` (List channels) | reads | Lists channels of the workspace, a page at a time. |
| `remove_from_channel` (Remove from a channel) | changes | Removes a user from a channel. |
| `send_message` (Send a message) | changes | Posts a message to a channel, or as a reply in a thread. |

**Privacy defaults** on this connector's connections

- credential: `next_cursor`
- personal: `email`, `name`, `real_name`
- identifier: `channel_id`, `channel`, `id`, `ts`, `user_id`
- organisational: `changed`, `created`, `deleted`, `found`, `is_archived`, `is_private`, `num_members`, `sent`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Slack API Web API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
