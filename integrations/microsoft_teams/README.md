# Microsoft Teams

Posts messages to a Microsoft Teams channel through a workflow that accepts webhook requests.

<!-- generated below: do not edit -->

<a id="microsoft_teams"></a>

## Reference

Posts messages to a Microsoft Teams channel through a workflow that accepts webhook requests.

Key `microsoft_teams`, declarative module, version 1.1.0, published by incentru. Capabilities: none.

**Setup**

1. In Teams, open the channel that should receive the messages and add a workflow that posts a card when a webhook request arrives.
2. Copy the address of the workflow trigger once it is saved.
3. Give the address in the connection. It lets incentru post to that one channel and nothing else.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `webhook_url` (Workflow address) | url | required | The address of a Teams workflow that starts on a webhook request and posts to a channel. Anyone who has it can post to the channel. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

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
