# Changelog

## 1.25.0

- Start from a script recognises an old script that works with Entra ID, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.24.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.23.0

- **Sign-ins.** List who signed in, from where and whether it worked, and see when each person last signed in. Both need Entra ID P1 or P2.
- **Account security.** Sign a person out everywhere, list the ways they prove who they are, and remove one, such as a lost phone.
- **Deleted people.** List them and restore them within 30 days. Deleting a person can be undone.
- **Guests.** List guests and who has not accepted yet, invite one and remove one.
- **Office details and managers.** See and change somebody's job title, department, phones, address and manager.
- **Groups.** Make, change, delete and restore groups, add and remove owners, list everybody in a group including the groups inside it, and compare or set the members from a list.
- **Administrator roles.** List the roles and who has them, and give or take one. The last Global Administrator can't be removed.
- **Devices.** List computers and phones with their owners and when they were last used, and block or unblock Windows computers.
- The connection check shows which of these the app may do.
- A request that Microsoft puts off because there are too many is sent again after the time it asks for.
- The new actions need more permissions, listed in the README. The rest works with the ones you have.

## 1.22.1

- App secrets and certificates are listed from up to 10,000 apps. It failed with "cost limit exceeded". From about 650 rows this also needs an incentru newer than 0.4.2.

## 1.22.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.21.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.
- Its fixes say where in the Microsoft Entra admin center to add a permission.

## 1.20.0

- Shows who has an administrator role, when the app has Directory.Read.All. When a group gives such a role, it is left out for people without a role of their own, because they may be in that group.
- When Entra ID doesn't say whether an account is on, that is left out.

## 1.19.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. Groups that can hold administrator roles are given only when you tick them. Dynamic groups, groups synced from a local directory and distribution lists are left as they are.
- List a user's groups returns every group, also when there are more than 999.
- Needs an incentru release that reads declarative language 15.

## 1.18.0

- A script does most of the setup: it makes the app registration and its client secret, and shows the page where the permissions are accepted. The way without the script is still there.
- The connection check tells looking from changing for groups and licences, also checks that people, the groups of a person and apps can be listed, and links to the page of the app where a permission is added.
- The setup says which permissions are enough to only look.

## 1.17.0

- The connection check names the missing permission in its title.
- A link opens App registrations.
- The app needs fewer permissions: GroupMember.ReadWrite.All instead of Group.ReadWrite.All, and LicenseAssignment.Read.All instead of Organization.Read.All. An app that has the older ones keeps working.
- The setup says what each permission is for.

## 1.16.0

- Undoing leaves an account that already was on turned on, also after "Turn an account back on".

## 1.15.0

- Before a group change, incentru shows the name of the person instead of an ID, and whether they are in the group.
- See if someone is in a group.

## 1.14.0

- Joins "Someone is joining": makes the account with a first password, which Microsoft asks the person to change, and adds it to the groups of a colleague. Groups that can hold administrator roles are a choice of their own, off unless you turn it on. Reading the groups of a colleague needs the permission Directory.Read.All, and adding people to groups that can hold administrator roles needs RoleManagement.ReadWrite.Directory. Dynamic groups, groups synced from a local directory and mail groups are left out.
- List a user's groups, and see which can hold administrator roles.
- Needs an incentru release that reads declarative language 11.

## 1.13.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the group in a form from a list instead of typing its id.

## 1.12.0

- More tasks run without an AI tool: find accounts that are turned off, check unused licences, and turn off the account of someone who left.
- Reading a user now says whether they can sign in and which licences they have, so changes show the sign-in state before you agree.
- Undoing "Remove a licence" gives the licence back with the same services turned off as before.
- Turning off an account that is already off changes nothing, so undoing it does not turn the account on.

## 1.11.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.10.0

- A watch for routines: app secrets and certificates that stop working within 30 days.
- List the secrets and certificates of the app registrations, with when each one ends. This needs the Application.Read.All application permission; without it the action says so.
- The watches have topics, so the ready-made routines pick them up.

## 1.9.0

- New action: list the enterprise apps in the tenant. It needs the Application.Read.All application permission, which is optional.
- Find lists the enterprise apps, with whether each is turned on, whether people must be assigned to it and its publisher, when the app may read them. A connection without Application.Read.All is still indexed for users and groups.

## 1.8.0

- Undoing "Create a user" deletes the account it made, also when you created it outside a task.
- Undoing "Change someone's groups" leaves alone a group membership that was already as asked before the task ran.
- Needs an incentru release that reads declarative language 9.

## 1.7.0

- The task that turns a disabled account back on is offered on that account's page while it is disabled. Needs an incentru release that reads declarative language 8.

## 1.6.0

- A watch for routines: licence plans with seats nobody uses. Free and trial plans, which Microsoft hands out with thousands of seats, are left out.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks incentru can run for you, after showing you every change and getting your OK: add a person with a first password and a group, set a new password they must change when they next sign in, turn a switched-off account back on, and add someone to a group or remove them from one.
- Joins the "Someone is leaving" task: turns off their account and, if you leave that step on, removes them from each of their groups. Both can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- incentru can now list your Entra ID users and groups, and each group's members, on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Lists of users, groups and group members can be read page by page with `next_link`, up to 999 at a time.
- Users and groups show when they were created.

## 1.3.1

- Shows the changes it asks you to approve in Romanian too.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Find accounts that are turned off" and "Check unused licences".

## 1.0.3

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.2

- Says in one plain sentence what an AI can do with Microsoft Entra ID.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in Entra ID.
- When the connection test fails, it says what went wrong and what to change in Entra ID.
- Optional settings show their usual value.

## 1.0.0

First release.
