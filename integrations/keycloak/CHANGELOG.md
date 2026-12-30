# Changelog

## 1.22.0

- Start from a script recognises an old script that works with Keycloak, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.21.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.20.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.19.0

- Pick the client whose users you want from a list instead of typing its client ID.
- Needs an incentru release that reads declarative language 18.

## 1.18.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.17.0

- Shows who has the realm's administrator role, when the client may see clients. For everyone else it is left out, because rights given through a group don't show.
- Shows who has an authenticator app set up. For everyone else it is left out, because a security key doesn't show.

## 1.16.0

- Joins "Someone changes team": takes a person out of the groups and subgroups the colleague in their new team is not in, and adds them to that colleague's groups. Groups that give administrator rights are given only when you tick them.
- incentru's list of groups now has the subgroups too, each with its path, and says who is in them. The first time, they may show up as new groups.
- List groups can include the subgroups.
- Needs an incentru release that reads declarative language 15.

## 1.15.0

- The link opens Keycloak's page for a new client in your realm.
- The connection check names each missing role, also for realm roles, clients and failed sign-ins.
- The setup says what each role is for.
- incentru recognises a Keycloak server from its address.
- Needs an incentru release that reads declarative language 13.

## 1.14.0

- Giving someone a realm role they already have, or taking away one they were not given, changes nothing, and so does undoing it.
- Before a role change, incentru shows the name of the person and whether they have the role directly, through another role or a group, or not at all.
- See if someone has a realm role.

## 1.13.0

- Undoing leaves an account that already was off turned off, also after "Someone is leaving".
- Before a group change or a sign-out, incentru shows the name of the person instead of an id, and whether they are in the group.
- See if someone is in a group.

## 1.12.0

- Joins "Someone is joining": makes the account with a first password, which Keycloak asks the person to change, and adds it to the groups of a colleague, subgroups included. Groups that give administrator rights are a choice of their own, off unless you turn it on.
- List a user's groups, and see which of them give administrator rights: through their own roles, a parent group or their name. The client needs the role view-clients for it.
- Create a user with a first password.
- Needs an incentru release that reads declarative language 11.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the group in a form from a list instead of typing its id.

## 1.10.0

- Every task now runs without an AI tool. New steps: list the accounts that are turned off, turn off someone who left, list failed sign-ins and sign someone out everywhere.
- A new check says when there are 20 or more failed sign-ins since yesterday. It finds nothing while the realm does not record sign-in events.

## 1.9.0

- Find lists the realm's clients, with their client ID, type and protocol and whether each is turned on, when the account has the realm-management role view-clients. An account without it is still indexed for people and groups.

## 1.8.0

- Undoing "Create a user" deletes the account it made, also when you created it outside a task.
- Undoing "Change someone's groups" leaves alone a group membership that was already as asked before the task ran.
- Needs an incentru release that reads declarative language 9.

## 1.7.0

- The task that turns a disabled account back on is offered on that account's page while it is disabled. Needs an incentru release that reads declarative language 8.

## 1.6.0

- Tasks incentru can run for you, after showing you every change and getting your OK: add a person with a first password and a group, set a temporary password they must change when they next sign in, turn a switched-off account back on, and add someone to a group or remove them from one.
- Joins the "Someone is leaving" task: turns off their account, signs them out everywhere and removes them from each of their groups (you can turn either step off). Turning off the account and the group changes can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.5.0

- New actions to list a person's sessions (also the offline ones), to sign someone out everywhere (also ending their offline sessions), to list failed sign-ins, to list clients (without their secrets) and to list who is signed in to a client.
- Failed sign-ins and clients need the realm-management roles view-events and view-clients; the other actions need no new role.
- Two new ready-made requests: see who failed to sign in, and sign someone out everywhere.

## 1.4.0

- incentru can now list your Keycloak users and groups, and each group's members, on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Lists of users, groups and group members now say where the next page starts, and there is a new action to list the members of a group.

## 1.3.1

- Shows the changes it asks you to approve in Romanian too.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Find accounts that are turned off" and "Set a new password for someone".

## 1.0.5

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.4

- Says in one plain sentence what an AI can do with Keycloak.

## 1.0.3

- The connection form explains each setting in plain words and says where to find it in Keycloak.
- When the connection test fails, it says what went wrong and what to change in Keycloak.
- Optional settings show their usual value.

## 1.0.2

- The logo is now Keycloak's own mark.

## 1.0.1

First release.
