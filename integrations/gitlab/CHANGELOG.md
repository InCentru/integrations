# Changelog

## 1.20.0

- Start from a script recognises an old script that works with GitLab, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.19.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.18.1

- Access tokens are listed when there are up to 10,000. It failed with "cost limit exceeded". From about 650 rows this also needs an incentru newer than 0.4.2.
- Tokens are read in the order they were made, so none is missed between pages. GitLab versions that do not know this order ignore it.

## 1.18.0

- Pick the issue to comment on from a list. Its project is filled in, and an issue of another project is refused.
- Typing the number still works.
- A comment on something that is not an issue number is refused before anything is sent.
- Needs an incentru release that reads declarative language 19.

## 1.17.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it. The day the token ends has its own line.

## 1.16.0

- Owners of a top-level group show as administrators. On your own GitLab server the server's administrators can't be told apart, so for everyone else this is left out.
- Shows who signs in with a second step, when GitLab tells it: only to a group's owners, in newer versions.

## 1.15.0

- The lists of users, issues and merge requests say when there are more than they read, and what they leave out is not noted as removed.

## 1.14.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups with the colleague's role. The roles of maintainer and owner are given only when you tick them. Their memberships in projects and subgroups stay, and groups filled from LDAP or SAML are left as they are.
- See if someone is in a group also says whether the group is filled from LDAP or SAML.
- Needs an incentru release that reads declarative language 15.

## 1.13.0

- The link opens GitLab's token page with the name and the api scope already filled in.
- The connection check says when the token can only read, when it ends, and whether the account can block users.
- incentru recognises a GitLab server from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.12.0

- Undoing "Take someone out of a group", or "Someone is leaving", gives people back their groups with the role and the end date they had.
- Blocking or unblocking an account, and adding someone to a group or taking them out, first looks how things are. When nothing needs to change it says so, and undoing never touches what was already there. A banned account stays banned.
- "Someone is leaving" and "Block someone who left" take people out of subgroups before their parent group, and block the account also when the groups can't be read.
- Before a group change, incentru shows the names of the person and the group, and their role.
- Adding someone to a group can set an end date.
- Taking someone out of a group can leave them in its subgroups and projects. Undoing "add to a group" does so, and keeps the memberships they had there.
- See if someone is in a group, and with which role.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the group or the project in a form from a list instead of typing its id.

## 1.10.0

- Every task now runs without an AI tool: see who has access to a group, block someone who left, find forgotten merge requests and see which pipelines failed.
- "Find a user" also finds one by ID.
- Before an account is blocked or unblocked, or someone joins or leaves a group, incentru shows the person's name.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- Watches for routines: personal access tokens that stop working within 30 days, pipelines that failed since yesterday, and merge requests nobody has touched for a month.
- List personal access tokens. An administrator's token sees everyone's tokens, any other token only its own.
- "List open merge requests" works without a project or group: it then looks at the 50 projects of the account that were active most recently.
- Giving both a project and a group to "List open merge requests" is refused.

## 1.7.0

- New action: list the merge requests, open, merged and closed, in every project the account is a member of.
- Find lists merge requests next to issues, with their project, labels, whether each is a draft and its target branch, and links to their author and assignees.

## 1.6.0

- The task that turns a blocked account back on is offered on that account's page while it is blocked. Needs an incentru release that reads declarative language 8.

## 1.5.0

- Tasks incentru can run for you, after showing you every change and getting your OK: add someone to a group with the role you choose, take someone out of a group, and let a blocked person sign in again.
- Joins the "Someone is leaving" task: shows their groups, blocks their account and, if you choose, takes them out of each group.
- Adding to a group, blocking and unblocking can be undone. Taking someone out of a group can't: add them back with their role.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Your AI can now list the open merge requests of a project or group, including those nobody has touched for a while, and the pipelines that failed since a day.
- It can make a project public or private, after showing you what it is now. Making one public always waits for your approval.
- It can show, add and remove the protection of a branch. Removing it always waits for your approval.
- It can list a project's releases and publish a new one.
- Listing projects can be limited to the public, internal or private ones.

## 1.3.0

- incentru can now list the users, groups with their members, issues and projects of the groups and projects your account belongs to on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See who has access to a group" and "Add someone to a group".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with GitLab.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in GitLab, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in GitLab.
- Optional settings show their usual value.

## 1.0.1

- The logo follows the text colour of the page it is shown on.

## 1.0.0

First release.
