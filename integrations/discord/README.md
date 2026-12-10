# Discord

Post messages to a Discord channel.

<!-- generated below: do not edit -->

<a id="discord"></a>

## Reference

Post messages to a Discord channel.

Key `discord`, declarative module, version 1.1.4, published by incentru. Capabilities: test.

**Setup**

1. In Discord, open Server Settings → Integrations → Webhooks. You need the Manage Webhooks permission.
2. Click New Webhook, give it a name and choose the channel it should post to.
3. Click Copy Webhook URL and paste the address here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Webhook address) | url | required | The address of a Discord webhook for one channel. Anyone who has it can post to that channel, so keep it private. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `send_message` (Send a message) | changes | Posts a message to the channel of the webhook, with no mentions unless you allow them. |

**Privacy defaults** on this connector's connections

- identifier: `channel_id`, `message_id`
- organisational: `sent`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Discord API Webhooks, with fixtures, not live

The compatibility report of each release lists the results with their dates.
