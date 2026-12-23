# Discord

Post messages to a Discord channel, list the server's channels and members, and change channel topics.

Archiving channels and scheduling messages are not covered: Discord offers neither.

<!-- generated below: do not edit -->

<a id="discord"></a>

## Reference

Post messages to a Discord channel, list the server's channels and members, and change channel topics.

Key `discord`, declarative module, version 1.6.0, published by incentru. Capabilities: test.

**Setup**

1. In Discord, open Server Settings → Integrations → Webhooks. You need the Manage Webhooks permission.
2. Click New Webhook, give it a name and choose the channel it should post to.
3. Click Copy Webhook URL and paste the address here.
4. To list channels and members or change topics, also make a bot: in the Discord Developer Portal create an application, open Bot, turn on Server Members Intent and click Reset Token. Add the bot to the server with the View Channels and Manage Channels permissions (OAuth2 → URL Generator, scope bot), and paste its token here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Webhook address) | url | required | The address of a Discord webhook for one channel. Anyone who has it can post to that channel, so keep it private. |
| `bot_token` (Bot token) | string | secret | Only to list channels and members and change channel topics: the token of a bot in the same server. Leave it empty to only post messages. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `get_channel` (Get a channel) | reads | Reads one channel of the Discord server the webhook belongs to: its name, kind, topic, category and when the newest message was written. Needs the bot token. |
| `list_channels` (List channels) | reads | Lists the channels of the Discord server the webhook belongs to: name, kind, category, topic and when the newest message was written (last_message; for a forum or media channel the newest post), null when there is none. Threads are not listed. With quiet_since it leaves out categories and lists only channels with no message since the start of that day (UTC), the longest silent first; otherwise channels come by category, then by name. Needs the bot token. |
| `list_members` (List members) | reads | Lists the members of the Discord server the webhook belongs to, 1000 at a time in the order they were given IDs, with their roles. Give next_after as after for the next page. Needs the bot token, and the Server Members Intent turned on for the bot in the Developer Portal. |
| `send_message` (Send a message) | changes | Posts a message to the channel of the webhook, with no mentions unless you allow them. |
| `set_channel_topic` (Change a channel's topic) | changes | Changes the topic of a channel in the Discord server the webhook belongs to. A topic is at most 1024 characters, 4096 in forum and media channels. The bot needs the Manage Channels permission in the channel. Discord lets a channel's topic change only twice in ten minutes. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `name`, `nickname`, `username`
- identifier: `category_id`, `channel_id`, `id`, `message_id`, `next_after`, `user_id`
- text: `topic`
- organisational: `bot`, `category`, `count`, `joined`, `last_message`, `roles`, `sent`, `type`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Discord API Webhooks, with fixtures, not live

The compatibility report of each release lists the results with their dates.
