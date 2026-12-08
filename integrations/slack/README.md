# Slack

Slack: send messages, find people by email, and list, create and manage channel members.

<!-- generated below: do not edit -->

<a id="slack"></a>

## Reference

Slack: send messages, find people by email, and list, create and manage channel members.

Key `slack`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create a Slack app for your workspace and add a bot user to it.
2. Under OAuth and Permissions, add the bot scopes the actions need: chat:write to send messages, users:read.email to find people, channels:read (and groups:read for private channels) to list channels, and channels:manage (groups:write for private channels) to create channels and change members.
3. Install the app to the workspace and copy the bot user OAuth token.
4. Invite the bot to the channels it should post in or manage.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `bot_token` (Bot token) | string | required, secret | The bot user OAuth token of your Slack app; it starts with xoxb-. Find it under OAuth and Permissions. |
| `base_url` (API address) | url | advanced | Only when Slack gives your workspace another API address; https://slack.com/api when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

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
- organisational: `changed`, `deleted`, `found`, `is_archived`, `is_private`, `num_members`, `sent`
- holds text people outside an AI session can write

## Tested with

- Slack API Web API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
