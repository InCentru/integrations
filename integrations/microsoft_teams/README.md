# Microsoft Teams

Posts messages to a Microsoft Teams channel through a workflow that accepts webhook requests.

<!-- generated below: do not edit -->

<a id="microsoft_teams"></a>

## Reference

Posts messages to a Microsoft Teams channel through a workflow that accepts webhook requests.

Key `microsoft_teams`, declarative module, version 1.1.1, published by incentru. Capabilities: none.

**Setup**

1. In Teams, open the Workflows app.
2. Choose the template Send webhook alerts to a channel.
3. Choose the team and channel that should receive the messages and click Save.
4. Copy the webhook address shown on the workflow's page and paste it here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Workflow address) | url | required | The address of a Teams workflow that posts to one channel when it receives a webhook request. Anyone who has it can post to that channel, so keep it private. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `send_message` (Send a message) | changes | Posts a card with an optional title and an optional link button to the channel. |

**Privacy defaults** on this connector's connections

- organisational: `sent`
- holds text people outside an AI session can write

## Tested with

- Microsoft Teams API Workflows webhook, with fixtures, not live

The compatibility report of each release lists the results with their dates.
