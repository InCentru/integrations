# Changelog

## 1.22.0

- Start from a script recognises an old script that works with Okta.
- Needs incentru 0.5.0 or later.

## 1.21.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.20.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.19.0

- Shows who has an administrator role: with an API token of an administrator who may see roles, or with an app whose scopes include okta.roles.read. For everyone else it is left out, because a role given through a group may not show.

## 1.18.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. Groups that hold administrator roles are given only when you tick them. Groups that Okta, an app or an active group rule fills are left as they are.
- List a user's groups can say which groups an active group rule fills.
- Needs an incentru release that reads declarative language 15.

## 1.17.0

- The connection check names the missing scope in its title.
- The setup uses an API token only. It also offered an app with a client secret, but Okta refuses a client secret for its own API scopes.

## 1.16.0

- Activating, unsuspending or deactivating someone who already is so changes nothing, and so does undoing it.
- Undoing a deactivation suspends the person again if they were suspended before, instead of letting them sign in. Someone who was staged is not put back, because Okta cannot make an account staged again.
- Activating or deactivating someone while Okta still finishes an earlier change goes by the state Okta is moving them to.
- Bring back a deactivated user, active or suspended.

## 1.15.0

- Suspending someone who already is suspended is no longer an error, so "Someone is leaving" goes on.
- Taking someone out of a group first looks whether they are in it, so undoing never adds a person who was not.
- Finds every group of a person who is in more than 200.
- Before a group change, incentru shows the name of the person instead of an id, and whether they are in the group.
- Taking out someone a group rule added tells you that the rule leaves them out from then on, also after an undo.
- See if someone is in a group.

## 1.14.0

- Joins "Someone is joining": makes the account with a first password, which Okta asks the person to change, and adds it to the groups of a colleague. Groups with administrator roles are a choice of their own, off unless you turn it on. Seeing them needs the scope okta.roles.read.
- List a user's groups, and see which have administrator roles.
- Find users with an Okta search expression, which takes capital and small letters as the same.
- Creating a user can ask for a new password at the first sign-in.
- Needs an incentru release that reads declarative language 11.

## 1.13.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the group or the app in a form from a list instead of typing its id.

## 1.12.0

- Every task now runs without an AI tool: find accounts never activated, turn off someone who left, sign someone out after a lost laptop and check who can use an app.
- Turning off someone who left suspends the account, which can be undone.
- "Someone is leaving" no longer tries to remove people from "Everyone" or from groups that come from an app, which Okta refuses, and goes on with the other steps when one fails.
- "List who has an app" shows whether each account is active, not the state of the app for that person.

## 1.11.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.10.0

- A watch for routines: active accounts nobody has used for 90 days, counting from when the account was made for someone who never signed in.
- "List users" gives when each person last signed in and when the account was made.

## 1.9.0

- Find lists the apps in Okta, with their status and sign-on mode, when the connection may read apps (okta.apps.read for an app). A connection that may not is still indexed for people and groups.

## 1.8.0

- Undoing "Create a user" deletes the account it made, also when you created it outside a task.
- "Add a group member" does nothing when the person already is a member, and then has nothing to undo. Undoing "Change someone's groups" leaves alone a group membership that was already as asked before the task ran.
- Needs an incentru release that reads declarative language 9.

## 1.7.0

- The task that turns a suspended account back on is offered on that account's page while it is suspended. A locked-out account no longer counts as turned off. Needs an incentru release that reads declarative language 8.

## 1.6.0

- Tasks incentru can run for you, after showing you every change and getting your OK: add a person with a first password and a group, set a new password for someone, let a suspended person back in, and add someone to a group or remove them from one.
- Joins the "Someone is leaving" task: suspends their account, signs them out everywhere and removes them from each of their groups (you can turn either step off). Suspending and the group changes can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.5.0

- New actions to sign someone out everywhere, list failed sign-ins, list apps, see an app and who has it, list a person's apps, and give or take away someone's app access.
- Two new tasks: sign someone out after a lost laptop, and check who can use an app.
- When you connect with an app, it asks for the extra scopes okta.logs.read, okta.apps.read and okta.apps.manage only for failed sign-ins and app access. All other actions ask for the same scopes as before.

## 1.4.0

- incentru can now list your Okta people and groups, with each group's members, on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- New action to list the members of a group.

## 1.3.2

- Shows the changes it asks you to approve in Romanian too.

## 1.3.1

- Corrects some of the Romanian wording.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Find accounts never activated" and "Set a new password for someone".

## 1.0.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.3

- Says in one plain sentence what an AI can do with Okta.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Okta.
- When the connection test fails, it says what went wrong and what to change in Okta.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Okta's own mark.

## 1.0.0

First release.
