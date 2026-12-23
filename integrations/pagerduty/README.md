# PagerDuty

Raise PagerDuty alerts, then acknowledge or resolve them, see incidents and who is on call, and put services into maintenance.

<!-- generated below: do not edit -->

<a id="pagerduty"></a>

## Reference

Raise PagerDuty alerts, then acknowledge or resolve them, see incidents and who is on call, and put services into maintenance.

Key `pagerduty`, declarative module, version 1.8.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to PagerDuty and open Services → Service Directory.
2. Open the service that should receive the alerts, or create one.
3. On its Integrations tab click Add another integration, choose Events API V2 and click Add.
4. Click the new integration, copy its Integration Key and paste it here.
5. To read incidents, on-call and services or to start and end maintenance windows, also create an API access key under Integrations → API Access Keys (read-only is enough for reading) and give the email address of a PagerDuty user.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `routing_key` (Integration key) | string | secret | The key of an Events API V2 integration on one PagerDuty service. It lets incentru send alerts to that service only. |
| `base_url` (Events address) | url | advanced | Only when PagerDuty gives your account another events address. Leave as it is otherwise. |
| `api_token` (API access key) | string | secret | Only to read incidents, on-call and services and to start or end maintenance windows. A read-only key is enough for reading. |
| `from_email` (Your email address in PagerDuty) | string |  | The email address of a PagerDuty user. PagerDuty records that user as the one who started a maintenance window. |
| `api_url` (API address) | url | advanced | Use https://api.eu.pagerduty.com for an account in the EU service region. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `acknowledge_alert` (Acknowledge an alert) | changes | Marks an open alert as being worked on. |
| `end_maintenance_window` (End a maintenance window) | changes | Ends a maintenance window that is on, or deletes one that has not started. Its services create incidents again at once, so alerts that come in page people. A window that is already over cannot be ended. |
| `get_maintenance_window` (Get a maintenance window) | reads | Reads one maintenance window: its services, when it starts and ends, and its description. |
| `list_incidents` (List incidents) | reads | Lists incidents, newest first, 100 a page: by default those that are triggered or acknowledged, on every service, however old. since and until narrow it to when incidents were created (a day such as 2026-12-01, or a time with its time zone). |
| `list_maintenance_windows` (List maintenance windows) | reads | Lists maintenance windows, 100 a page: open (ongoing or still to come) by default, or ongoing, future, past or all. While a window is on, its services create no incidents. |
| `list_services` (List services) | reads | Lists services with their IDs and status (active, warning, critical, maintenance or disabled), 100 a page, optionally those whose name matches a search text. A service in maintenance shows maintenance. |
| `resolve_alert` (Resolve an alert) | changes | Closes an alert. |
| `start_maintenance_window` (Start a maintenance window) | changes | Puts services into maintenance until a time or for a number of hours: while it lasts, PagerDuty creates no incidents for them, so nobody is paged. It starts now, or at start when given; a start in the past becomes now. Needs the connection's email address of a PagerDuty user, whom PagerDuty records as its creator. |
| `trigger_alert` (Trigger an alert) | changes | Opens an alert, or adds to the open one with the same dedup key, on the service of the integration. |
| `who_is_on_call` (Show who is on call) | reads | Shows who is on call now on each escalation policy and level, with the schedule that puts them there (null when they are on the policy directly) and when their shift ends (null when it does not). Sorted by policy, then level, 100 a page. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `created_by`, `email`, `person`
- identifier: `dedup_key`, `incident_id`, `number`, `policy_id`, `service_id`, `service_ids`, `url`, `user_id`, `window_id`
- text: `description`, `title`
- organisational: `acknowledged`, `count`, `created`, `end`, `ended`, `escalation_policy`, `level`, `next_offset`, `policy`, `priority`, `resolved`, `schedule`, `service`, `services`, `start`, `status`, `triggered`, `urgency`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-personal`

## Tested with

- PagerDuty API Events v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
