# Grafana

Manage Grafana people, roles and teams, see firing alerts and silence them, list dashboards and check data sources.

## Someone changes team

Pick the person and a colleague from their new team. They leave the teams the colleague is not in and join the ones the colleague is in,
as an ordinary member. Their role in the organisation stays as it is. A team that another system fills, such as LDAP, can't be left
here.

Grafana gives the members of one team at a time, so with more than 500 teams Grafana is left out of this task.

<!-- generated below: do not edit -->

<a id="grafana"></a>

## Reference

Manage Grafana people, roles and teams, see firing alerts and silence them, list dashboards and check data sources.

Key `grafana`, declarative module, version 1.19.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Grafana as an administrator and open the page with the link by the token field. Type incentru as the display name, choose the role Admin and click Create. Admin is needed for people and teams; Editor is enough for alerts, silences and dashboards.
2. Click Add service account token, then Generate token, and copy the token: Grafana shows it only once.
3. Creating, disabling and deleting users needs a Grafana server administrator, which a service account can't be. For those, leave the token empty and enter a server administrator's username and password.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Grafana at in your browser, without /api. |
| `token` (Service account token) | string | secret | A token of a Grafana service account. incentru uses it when it is set, and the username and password only when it is empty. |
| `username` (Admin username) | string |  | Only when no token is given: the username of a Grafana server administrator. |
| `password` (Admin password) | string | secret | Only when no token is given: the password of that server administrator. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_team` (Add a person to a team) | changes | Adds a person to a team, as a member or a team administrator. Nothing changes if they are already in it. |
| `create_user` (Create a person) | changes | Creates a user, and sets the role in the organisation when one is given. |
| `data_source_health` (Check data sources) | reads | Checks up to 100 data sources: ok, problem (with Grafana's message), no health check or no answer, and counts the problems. |
| `delete_user` (Delete a person) | changes | Deletes a user from Grafana, with their memberships in every organisation and team. |
| `disable_user` (Disable a person) | changes | Disables a user so they cannot sign in. |
| `enable_user` (Enable a person) | changes | Enables a disabled user. |
| `find_user` (Find a person) | reads | Finds the person in the organisation whose login or email is the one given. |
| `firing_alerts` (List firing alerts) | reads | Lists Grafana's own alerts firing now, with rule, folder, labels, summary and start. Silenced ones need “Include silenced”; no other Alertmanagers. |
| `get_team_member` (See if someone is in a team) | reads | Says whether a person is in a team, with their role in it and the names of both. |
| `list_dashboards` (List dashboards) | reads | Lists dashboards with their folder and tags, 100 a page, optionally those whose title contains a text or that have a tag. |
| `list_silences` (List silences) | reads | Lists silences of Grafana's own Alertmanager: what they match, until when, why and who made them. Ended ones need “Include ended”. |
| `list_team_members` (List a team's members) | reads | Lists the members of a team, with their login and email. |
| `list_teams` (List teams) | reads | Lists the teams in the organisation, a page at a time. |
| `list_users` (List people) | reads | Lists the people in the organisation, with their role and when they were last active, a page at a time. |
| `remove_from_org` (Remove a person from the organisation) | changes | Removes a person from the organisation; Grafana deletes a user who is in no other. For a non-member nothing changes. |
| `remove_from_team` (Remove a person from a team) | changes | Removes a person from a team. Nothing changes if they are not in it. |
| `remove_silence` (Remove a silence) | changes | Ends a silence, so the alerts it muted send notifications again at once. Silence IDs come from “List silences”. |
| `set_role` (Set a role) | changes | Sets a person's role in the organisation. |
| `silence_alert` (Silence an alert) | changes | Stops one alert rule's notifications for a time, optionally only for some labels; it still fires and shows. Rule IDs: “List firing alerts”. |

**Privacy defaults** on this connector's connections

- personal: `created_by`, `email`, `name`, `team`
- identifier: `fingerprint`, `id`, `login`, `rule_uid`, `silence_id`, `team_id`, `uid`, `url`, `user_id`
- text: `comment`, `message`, `summary`
- organisational: `added`, `alert`, `changed`, `count`, `deleted`, `disabled`, `folder`, `found`, `health`, `labels`, `last_seen`, `matchers`, `member_count`, `member`, `more`, `next_page`, `previous_role`, `problems`, `removed`, `role`, `silenced`, `since`, `source`, `state`, `synced`, `tags`, `title`, `type`, `until`
- recommended preset for new connections: `hide-personal`

## Tested with

- Grafana 13.4.0, live
- Grafana 12.4.17, live

The compatibility report of each release lists the results with their dates.
