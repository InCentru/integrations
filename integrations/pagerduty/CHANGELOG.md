# Changelog

## 1.15.0

- Start from a script recognises an old script that works with PagerDuty.
- Needs incentru 0.5.0 or later.

## 1.14.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.13.0

- The approval of a maintenance window lists the services by name.

## 1.12.0

- Incidents that are resolved leave the list of incidents without being noted as removed.
- Needs an incentru release that reads declarative language 15.

## 1.11.1

- List incidents: tick the statuses instead of writing them.

## 1.11.0

- Pause alerts for maintenance until a time you choose, instead of for a number of hours.
- Needs an incentru release that reads declarative language 14.

## 1.10.0

- The setup names the menu where PagerDuty keeps API access keys now.

## 1.9.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the services in a form from a list instead of typing their ids.

## 1.8.0

- Every task now runs without an AI tool: open an alert, close an alert, see who is on call, and pause alerts for maintenance for a few hours.
- New task: end maintenance early.
- "Start a maintenance window" takes a number of hours instead of an end time, and shows the names of the services.
- Undoing an alert closes it, and undoing a maintenance window works: it used to fail because the window's ID was missing.
- The check for open incidents leads to the task that shows who is on call.

## 1.7.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.6.0

- The watches have topics, so the ready-made routines pick them up.

## 1.5.0

- Find lists the incidents that are triggered or acknowledged, with their urgency, priority, service and who they are assigned to, and the services with their status, when the connection has an API access key. A resolved incident leaves the list.
- "List incidents" and "List services" can give an empty list instead of an error when the connection has no API access key.

## 1.4.0

- A watch for routines: open incidents.
- Needs an incentru release that reads declarative language 7.

## 1.3.0

- With an API access key in the connection, lists incidents, shows who is on call, lists services, and lists, starts and ends maintenance windows. Sending alerts still needs only the integration key, and a connection may have either key or both.
- The connection test checks the API access key when there is one.
- Accounts in the EU service region can set the API address to https://api.eu.pagerduty.com.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "Raise an alert" and "Close an alert".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with PagerDuty.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in PagerDuty.
- A wrongly copied setting is explained in plain words.
- Optional settings show their usual value.

## 1.0.1

- The logo is now PagerDuty's own mark.

## 1.0.0

First release.
