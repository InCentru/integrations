# Changelog

## 1.21.0

- Start from a script recognises an old script that works with Grafana.
- Needs incentru 0.5.0 or later.

## 1.20.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.19.0

- One field for the team: pick it or type its name. The team's ID is under "More options".
- Needs an incentru release that reads declarative language 18.

## 1.18.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.17.0

- What Grafana doesn't tell about an account is left out instead of shown as no.

## 1.16.0

- Joins "Someone changes team": takes a person out of the teams the colleague in their new team is not in, and adds them to that colleague's teams as an ordinary member.
- Before a team change, incentru shows the name of the team, whether the person is in it and their role.
- Taking someone out of a team that another system, such as LDAP, put them in is refused with a clear message.
- See if someone is in a team.
- Needs an incentru release that reads declarative language 15.

## 1.15.0

- Silence an alert during maintenance until a time you choose, instead of for a number of hours.
- Needs an incentru release that reads declarative language 14.

## 1.14.0

- The link opens Grafana's page for a new service account.
- The connection check says what the account can't do and which role is missing.
- The setup says when the role Editor is enough.
- incentru recognises a Grafana server from its address.
- Needs an incentru release that reads declarative language 13.

## 1.13.0

- Setting a role that someone already has changes nothing.
- Undoing a new role gives back the role the person had before, also in "Someone is joining".
- Setting the role of someone who is not in the organisation says so.

## 1.12.0

- Turning an account off or on, and adding someone to a team or taking them out, says when nothing needed to change, and undoing never touches what was already there.
- Undoing a removal from a team makes team administrators administrators again.
- Adding someone to a team can make them a team administrator.
- Taking someone out of a team that does not exist is an error.

## 1.11.0

- Joins "Someone is joining": makes the account with a first password, the role of a colleague and their teams. The Admin role is a choice of its own, off unless you turn it on.
- Add someone to a team, or take them out, by picking the team. The team's name still works, but is no longer required: give one of the two.
- Creating a person can be undone.
- Creating a person with a role also works in a Grafana that puts new people in another organisation: they are added to this one.
- Needs an incentru release that reads declarative language 11.

## 1.10.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the team in a form from a list instead of typing its id.

## 1.9.0

- Every task now runs without an AI tool: see who has access, change someone's role, turn off someone who left, check what is firing, and silence an alert for a few hours.
- New task: turn an account back on.
- "Someone is leaving" also turns off the person's Grafana account.
- "Silence an alert" takes a number of hours instead of an end time.
- Before a role changes or an account is turned on or off, incentru shows the person's name and what they have now. Turning an account on or off can be undone.
- When a service account token is used to turn accounts on or off, the error says that Grafana needs a server administrator's sign-in for it.
- Undoing a silence works: it used to fail because the silence's ID was missing.
- People who never signed in show no last activity, not a date ten years ago.

## 1.8.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.7.0

- The watches have topics, so the ready-made routines pick them up.

## 1.6.0

- New action: list a team's members.
- "List people" also says when each person was last active.
- Find lists Grafana's people, with their role, whether each is an admin or disabled and when they were last active, and the teams with their members.

## 1.5.0

- A watch for routines: alerts that are firing.
- Needs an incentru release that reads declarative language 7.

## 1.4.0

- Lists the alerts of Grafana's alert rules that fire now, silences one until a time (only its notifications stop) and removes a silence. Lists silences.
- Lists dashboards with their folder and tags.
- Checks every data source and says which work, which have a problem and which have no health check.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Offers ready-made requests to start from, such as "See who has access" and "Let someone edit dashboards".

## 1.1.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.1.3

- Says in one plain sentence what an AI can do with Grafana.

## 1.1.2

- The connection form explains each setting in plain words and says where to find it in Grafana, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Grafana.
- Optional settings show their usual value.

## 1.1.1

- The logo is now Grafana's own mark.

## 1.1.0

- Creating a person whose email address or login is taken now fails as a conflict.
- Removing someone from the organisation who is not a member no longer fails: nothing changes and
  `removed` is false.
- New action `delete_user` deletes a person from Grafana.

## 1.0.0

First release.
