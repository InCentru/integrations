# PagerDuty

Raise PagerDuty alerts for the people on call, then acknowledge or resolve them.

<!-- generated below: do not edit -->

<a id="pagerduty"></a>

## Reference

Raise PagerDuty alerts for the people on call, then acknowledge or resolve them.

Key `pagerduty`, declarative module, version 1.1.0, published by incentru. Capabilities: none.

**Setup**

1. Sign in to PagerDuty and open Services → Service Directory.
2. Open the service that should receive the alerts, or create one.
3. On its Integrations tab click Add another integration, choose Events API V2 and click Add.
4. Click the new integration, copy its Integration Key and paste it here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `routing_key` (Integration key) | string | required, secret | The key of an Events API V2 integration on one PagerDuty service. It lets incentru send alerts to that service only. |
| `base_url` (Events address) | url | advanced | Only when PagerDuty gives your account another events address. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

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
- recommended preset for new connections: `hide-personal`

## Tested with

- PagerDuty API Events v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
