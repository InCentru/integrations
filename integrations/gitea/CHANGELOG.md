# Changelog

## 1.21.0

- Start from a script recognises an old script that works with Gitea.
- Needs incentru 0.5.0 or later.

## 1.20.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.19.0

- Each issue and pull request in the list now carries its number and its repository, for actions that ask for them.
- Needs an incentru release that reads declarative language 19.

## 1.18.0

- Pick the repository from a list instead of typing its name.
- One field for the team: pick it or type its name. The team's ID is under "More options".
- Needs an incentru release that reads declarative language 18.

## 1.17.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.16.0

- Gitea tells only a site administrator who is an administrator and who is blocked. With another account these are now left out instead of shown as no.
- Shows when each person last signed in, when Gitea tells it.

## 1.15.0

- Joins "Someone changes team": takes a person out of the teams the colleague in their new team is not in, and adds them to that colleague's teams. Owner and administrator teams are added only when you tick them.
- Needs an incentru release that reads declarative language 15.

## 1.14.0

- The connection check says which permission the token lacks for managing users, teams, issues and repositories.
- The token needs fewer permissions: reading is enough for user, and admin is only for managing users.
- incentru recognises a Gitea server from its address.
- Needs an incentru release that reads declarative language 13.

## 1.13.0

- Adding someone to a team, taking them out, suspending and unsuspending can be undone wherever you run them, not only in a task.
- Undoing leaves things as they were: someone who already was in the team stays in it, and an account that already was suspended stays suspended.
- Before a team change, incentru shows the team's name and whether the person is in it, also when you picked the team from the list.
- See if someone is in a team.
- A team given by its id no longer needs an organisation.

## 1.12.0

- Joins "Someone is joining": makes the account with a first password, which Gitea asks the person to change, and adds it to the teams of a colleague. Owner and administrator teams are a choice of their own, off unless you turn it on.
- Add someone to a team, or take them out, by picking the team. The team's name still works, but is no longer required: give one of the two.
- Creating a user can be undone.
- Needs an incentru release that reads declarative language 11.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the team in a form from a list instead of typing its name or id.

## 1.10.0

- Every task now runs without an AI tool: see who is in each team, block someone who left, find forgotten pull requests and see which workflow runs failed.
- Before an account is blocked or let back in, or someone joins or leaves a team, incentru shows the person's name.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- Watches for routines: workflow runs that failed since yesterday, and pull requests nobody has touched for a month.

## 1.7.0

- The task that turns a suspended account back on is offered on that account's page while it is suspended. Needs an incentru release that reads declarative language 8.

## 1.6.0

- A watch for routines: people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks incentru can run for you, after showing you every change and getting your OK: create an account for a new colleague, let someone sign in again, and add someone to a team or take them out of one.
- A new account gets a first password that Gitea asks them to change when they first sign in.
- Joins the "Someone is leaving" task: stops them signing in and, if you choose, takes them out of each of their teams.
- Each of these changes can be undone, and creating an account is undone by deleting it.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Your AI can now list the open pull requests, including those nobody has touched for a while, and the Gitea Actions runs that failed since a day.
- It can make a repository public or private, after showing you what it is now. Its forks change with it, and the preview says how many there are. Making one public always waits for your approval.
- It can show, add and remove the protection of a branch. Removing it always waits for your approval.
- It can list a repository's releases and create a new one, as a draft unless you ask to publish it.
- The access token needs the repository permission for these. The setup steps say so.

## 1.3.0

- incentru can now list your Gitea users, teams and their members, issues and pull requests, and repositories on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- The list covers the default organisation's members, teams, repositories, issues and pull requests. With no default organisation set, it covers your own account's repositories and issues, and lists every user only when the account is a site administrator.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See who is in each team" and "Add someone to a team".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with Gitea.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Gitea, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Gitea.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Gitea's own mark.

## 1.0.0

First release.
