# PagerDuty

Sends alerts to PagerDuty through an Events API v2 integration: trigger, acknowledge and resolve.

<!-- generated below: do not edit -->

<a id="pagerduty"></a>

## Reference

Sends alerts to PagerDuty through an Events API v2 integration: trigger, acknowledge and resolve.

Key `pagerduty`, declarative module, version 1.0.0, published by incentru. Capabilities: none.

**Setup**

1. In PagerDuty, open the service that should receive the alerts, or create one.
2. On its Integrations tab add an integration of type Events API v2.
3. Copy its integration key into the connection. That key is all the actions need.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `routing_key` (Integration key) | string | required, secret | The integration key of an Events API v2 integration on a service, shown on the service's Integrations tab. |
| `base_url` (Events address) | url | advanced | Only when PagerDuty gives your account another events address; https://events.pagerduty.com when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `acknowledge_alert` (Acknowledge an alert) | changes | Marks an open alert as being worked on. |
| `resolve_alert` (Resolve an alert) | changes | Closes an alert. |
| `trigger_alert` (Trigger an alert) | changes | Opens an alert, or adds to the open one with the same dedup key, on the service of the integration. |

**Privacy defaults** on this connector's connections

- identifier: `dedup_key`
- organisational: `acknowledged`, `resolved`, `triggered`
- holds text people outside an AI session can write

## Tested with

- PagerDuty API Events v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
