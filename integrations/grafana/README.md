# Grafana

Manage Grafana people, roles and teams, see firing alerts and silence them, list dashboards and check data sources.

<!-- generated below: do not edit -->

<a id="grafana"></a>

## Reference

Manage Grafana people, roles and teams, see firing alerts and silence them, list dashboards and check data sources.

Key `grafana`, declarative module, version 1.9.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Grafana as an administrator.
2. Open Administration → Users and access → Service accounts and click Add service account. Type incentru as the display name, choose the role Admin and click Create.
3. Click Add service account token, then Generate token, and copy the token: Grafana shows it only once.
4. Creating, disabling and enabling users needs a Grafana server administrator, which a service account token cannot be. For those actions enter the username and password of a server administrator instead.
5. Paste the token (or the administrator's username and password) here with your server's address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Grafana at in your browser, without /api. |
| `token` (Service account token) | string | secret | A token of a Grafana service account with the Admin role. incentru uses it when it is set. |
| `username` (Admin username) | string |  | Only when no token is given: the username of a Grafana server administrator. |
| `password` (Admin password) | string | secret | Only when no token is given: the password of that server administrator. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add a person to a team) | changes | Adds a person to a team. Nothing changes if they are already in it. |
| `create_user` (Create a person) | changes | Creates a user, and sets the role in the organisation when one is given. |
| `data_source_health` (Check data sources) | reads | Runs the health check of every data source, up to 100, and says for each whether it works: ok, problem (with Grafana's message), no health check (the plugin has none) or no answer. problems counts those that are not ok. |
| `delete_user` (Delete a person) | changes | Deletes a user from Grafana, with their memberships in every organisation and team. |
| `disable_user` (Disable a person) | changes | Disables a user so they cannot sign in. |
| `enable_user` (Enable a person) | changes | Enables a disabled user. |
| `find_user` (Find a person) | reads | Finds the person in the organisation whose login or email is the one given. |
| `firing_alerts` (List firing alerts) | reads | Lists the alerts of Grafana's own alert rules that fire now, with the rule, its folder, labels, summary and since when it fires. Silenced alerts are left out unless include_silenced is on. Alerts of other Alertmanagers, such as a Prometheus one, are not shown. |
| `list_dashboards` (List dashboards) | reads | Lists dashboards with their folder and tags, 100 a page, optionally those whose title contains a text or that have a tag. |
| `list_silences` (List silences) | reads | Lists the silences of Grafana's own Alertmanager: what they match, until when, why and who made them. Ended silences are left out unless include_ended is on. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, with their login and email. |
| `list_teams` (List teams) | reads | Lists the teams in the organisation, a page at a time. |
| `list_users` (List people) | reads | Lists the people in the organisation, with their role and when they were last active, a page at a time. |
| `remove_from_org` (Remove a person from the organisation) | changes | Removes a person from the organisation. Grafana deletes a user who belongs to no other organisation. For someone who is not a member, nothing changes and removed is false. |
| `remove_from_team` (Remove a person from a team) | changes | Removes a person from a team. Nothing changes if they are not in it. |
| `remove_silence` (Remove a silence) | changes | Ends a silence, so the alerts it muted send notifications again at once. list_silences gives the silence_id. |
| `set_role` (Set a role) | changes | Sets a person's role in the organisation. |
| `silence_alert` (Silence an alert) | changes | Stops the notifications of one alert rule until a time or for a number of hours, optionally only for the instances with some labels. The alert still fires and shows in Grafana; only its notifications stop. firing_alerts gives the rule_uid. |

**Privacy defaults** on this connector's connections

- personal: `created_by`, `email`, `name`, `team`
- identifier: `fingerprint`, `id`, `login`, `rule_uid`, `silence_id`, `uid`, `url`, `user_id`
- text: `comment`, `message`, `summary`
- organisational: `added`, `alert`, `count`, `deleted`, `folder`, `found`, `health`, `labels`, `last_seen`, `matchers`, `member_count`, `more`, `next_page`, `problems`, `removed`, `role`, `silenced`, `since`, `source`, `state`, `tags`, `title`, `type`, `until`
- recommended preset for new connections: `hide-personal`

## Tested with

- Grafana 13.4.0, live
- Grafana 12.4.17, live

The compatibility report of each release lists the results with their dates.
