# Changelog

## 1.15.0

- Start from a script recognises an old script that works with Redmine.
- Needs incentru 0.5.0 or later.

## 1.14.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.13.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.12.0

- Shows who signs in with a second step.
- Redmine 5 doesn't say who is locked, so that is left out instead of showing everyone as active.

## 1.11.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. Groups for administrators are added only when you tick them.
- Pick a group from a list where you had to type its number.
- Before a group change, incentru shows the names of the person and the group.
- List the groups, list a group's members, and see if someone is in a group.
- Groups show up in search.
- Needs an incentru release that reads declarative language 15.

## 1.10.0

- The connection check says whether the user can manage users and groups.
- incentru recognises a Redmine server from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.9.0

- Undoing a lock gives the account the status it had before. An account waiting for approval goes back to waiting, not to active.
- Locking an account that is locked already, or unlocking an active one, changes nothing and says so.
- Set an account's status: active, locked or waiting for approval.
- Looking up a person, and the preview of a change, tell an account that waits for approval from an active one.

## 1.8.0

- Joins "Someone is joining": makes the account with a first password, which Redmine asks the person to change, and adds it to the groups and projects of a colleague, with the same roles. The password is never emailed.
- See a user's groups and projects, add someone to a group or take them out, and delete a user.
- Add someone to a project with several roles at once: give them in roles. role still works, but is no longer required: give one of the two.
- Creating a user can ask for a new password at the first sign-in, and can be undone.
- Removing someone from a project also works when the project has more than 100 members.
- Needs an incentru release that reads declarative language 11.

## 1.7.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the issue or the project in a form from a list instead of typing its id.
- Choose the status of issues and versions from a short menu.

## 1.6.0

- The tasks now run without an AI tool: report a problem, lock and unlock an account, list the projects, find issues nobody has touched and see what is left in a version.
- New tasks: see someone's open issues, and assign the issues of a project that nobody has picked up. Each change is shown first and can be undone.
- "Someone is leaving" can hand over the person's open issues and lock their Redmine account.
- The reports have a section for Redmine: issues opened, closed, open now and past their due date.
- Routines can look for issues past their due date, and for issues nobody has picked up for 3 days.
- "List issues" can list issues nobody has, issues past their due date, issues created some days ago and issues not changed for some days, and says when each is due.
- "Update several issues" can also take the person off issues, with none as the person.
- New actions: read one user account, and count issues.
- Locking and unlocking a person, and creating an issue, show what will change first. Locking and unlocking can be undone.

## 1.5.0

- New action: list the user accounts, with an administrator's API key.
- Find lists Redmine's people, with their email, login, whether each is an administrator or locked, and their last sign-in. A connection without an administrator's key is still indexed for issues and projects.

## 1.4.0

- List, read, create and update a project's versions.
- Change up to 100 issues at once: assign them, set their status, move them to another project, plan them for a version or add a note. Redmine quietly ignores changes it does not allow, so incentru reads each issue again and lists those that stayed as they were.
- "List issues" can now list only open or closed issues, one project, one person, one version, or the issues nobody has changed since a date. It also says who has each issue and which version it is planned for.
- Two new ready-made requests: find issues nobody has touched, and see what is left in a version.

## 1.3.0

- incentru can now list your Redmine issues and projects on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- New "List issues" request: lists issues from every project the key can see, open and closed.
- "List projects" now also says whether each project is active, closed or archived, and whether it is public.

## 1.2.1

- Corrects some of the Romanian wording.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "List the projects" and "Report a problem".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with Redmine.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Redmine, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Redmine.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Redmine's own mark.

## 1.0.0

First release.
