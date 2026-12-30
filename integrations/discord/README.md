# Discord

Post messages to a Discord channel, list the server's channels and members, and change channel topics.

Archiving channels and scheduling messages are not covered: Discord offers neither.

<!-- generated below: do not edit -->

<a id="discord"></a>

## Reference

Post messages to a Discord channel, list the server's channels and members, and change channel topics.

Key `discord`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. In Discord, open Server Settings → Integrations → Webhooks. You need the Manage Webhooks permission.
2. Click New Webhook, choose the channel it should post to and click Copy Webhook URL.
3. Only to list channels and members or change topics, also make a bot with the link by the Bot token field: type incentru as the name and click Create. Open Bot, turn on Server Members Intent, click Reset Token and copy the token.
4. Add the bot to your server: copy the Application ID from General Information and open https://discord.com/oauth2/authorize?scope=bot&permissions=1040&client_id= with that ID at its end. It asks for View Channels (to list them) and Manage Channels (to change topics).

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Webhook address) | url | required | The address of a Discord webhook for one channel. Anyone who has it can post to that channel, so keep it private. |
| `bot_token` (Bot token) | string | secret | Only to list channels and members and change channel topics: the token of a bot in the same server. Leave it empty to only post messages. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `get_channel` (Get a channel) | reads | Reads one channel of the Discord server: name, kind, topic, category and time of the newest message. Needs the bot token. |
| `list_channels` (List channels) | reads | Lists the Discord server's channels, not threads, with topic and newest message. With "Quiet since", only those silent since that day (UTC). Needs the bot token. |
| `list_members` (List members) | reads | Lists the server's members and roles, 1000 a page. Needs the bot token and the bot's Server Members Intent. |
| `send_message` (Send a message) | changes | Posts a message to the channel of the webhook, with no mentions unless you allow them. |
| `set_channel_topic` (Change a channel's topic) | changes | Changes a channel's topic, at most 1024 characters (4096 in forums and media), at most twice in ten minutes. The bot needs Manage Channels. |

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
