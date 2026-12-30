# Changelog

## 1.19.0

- Start from a script recognises an old script that works with ServiceNow, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.18.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.17.1

- Listing a person's groups works when they are in 500 groups. It failed with "cost limit exceeded".
- Groups and their administrator rights are listed when up to 1,000 roles hold an administrator role.

## 1.17.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.16.1

- When ServiceNow doesn't say whether an account is active, incentru shows "not known" instead of treating it as active.

## 1.16.0

- Customer contacts and consumers are marked as people outside your organisation, so they are not counted among those who have access.
- Shows when each person last signed in.

## 1.15.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. Groups that give administrator rights are added only when you tick them.
- Seeing the groups needs read access to the tables sys_group_has_role and sys_user_role_contains, as "Someone is joining" does. Without it, ServiceNow is left out of the task and the rest keeps working.
- Pick a group from a list where you had to paste its sys_id.
- Before a group change, incentru shows the names of the person and the group.
- List the groups, and see if someone is in a group.
- Groups show up in search.
- Needs an incentru release that reads declarative language 15.

## 1.14.0

- The connection check says when the account may not read incidents or group members, and which role gives that.

## 1.13.0

- Joins "Someone is joining": makes the account, without a password, and adds it to the groups of a colleague. Groups with a role that has admin in its name, or that contains an administrator role, their own or from a group above them, are a choice of their own, off unless you turn it on. Seeing them needs read access to the tables sys_group_has_role and sys_user_role_contains. Undoing turns the account off; its user name stays taken.
- List a user's groups, add someone to a group and take them out.
- Creating a user can be undone.
- Needs an incentru release that reads declarative language 11.

## 1.12.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the incident in a form from a list instead of typing its id.
- Choose in a list which values Query a table shows: as people see them, as stored, or both.

## 1.11.0

- "Summarise open incidents", "Summarise a day's incidents", "Report a problem" and "Deactivate someone who left" run without an AI tool.
- New action: reactivate a user. Deactivating a user can be undone, also in "Someone is leaving".
- Deactivating a user shows their name first, and leaves an account that is already deactivated as it is.
- "Create an incident" takes the caller's ID, so it names the right person when several share a name.

## 1.10.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.9.0

- The watches have topics, so the ready-made routines pick them up.

## 1.8.0

- Find shows when users, incidents and articles were created and last changed.
- "Query a table" can give values as stored (times in UTC) or both ways, with display_value.

## 1.7.0

- Joins the ready-made reports with the incidents opened and resolved in the period, the incidents still active now and the oldest active incidents.
- Count tickets: the records of a table opened and resolved in a period, and those still active.

## 1.6.0

- A watch for routines: tickets past their deadline.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Joins the "Someone is leaving" task that incentru runs for you, after showing you every change and getting your OK: it lists the open incidents assigned to the person who is leaving, assigns them to the person who takes over, and turns off their account. Turning the account back on is done in ServiceNow.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- incentru can now list your ServiceNow incidents, users and knowledge articles on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Going through a long table no longer stops early when ServiceNow leaves out records the user may not see.

## 1.3.0

- Assigns up to 100 records of one table at a time, or changes their state or priority, or adds a work note to each.
- Lists the SLAs that are breached and still running, with the record each belongs to and who has it.
- Lists answers to surveys, such as the customer satisfaction survey.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "Summarise open incidents" and "Summarise today's incidents".

## 1.0.3

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.
- Ticket text reaches your AI as a short summary once you set up a local model for summaries; until then it stays hidden.

## 1.0.2

- Says in one plain sentence what an AI can do with ServiceNow.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in ServiceNow.
- When the connection test fails, it says what went wrong and what to change in ServiceNow.
- Optional settings show their usual value.

## 1.0.0

First release.
