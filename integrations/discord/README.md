# Discord

Posts messages to a Discord channel through its webhook.

<!-- generated below: do not edit -->

<a id="discord"></a>

## Reference

Posts messages to a Discord channel through its webhook.

Key `discord`, declarative module, version 1.1.1, published by incentru. Capabilities: test.

**Setup**

1. Open the settings of the channel that should receive the messages and choose Integrations, then Webhooks.
2. Create a webhook, name it and copy its address.
3. Give the address in the connection. It lets incentru post to that one channel and nothing else.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Webhook address) | url | required | The address of a channel webhook, made in the channel settings under Integrations, Webhooks. Anyone who has it can post to the channel. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `send_message` (Send a message) | changes | Posts a message to the channel of the webhook, with no mentions unless you allow them. |

**Privacy defaults** on this connector's connections

- identifier: `channel_id`, `message_id`
- organisational: `sent`
- holds text people outside an AI session can write

## Tested with

- Discord API Webhooks, with fixtures, not live

The compatibility report of each release lists the results with their dates.
