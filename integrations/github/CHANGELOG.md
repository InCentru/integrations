# Changelog

## 1.21.0

- Start from a script recognises an old script that works with GitHub.
- Needs incentru 0.5.0 or later.

## 1.20.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.19.0

- Pick the issue or pull request to comment on from a list. Its repository is filled in, and an issue of another repository is refused.
- Typing the number still works.
- Needs an incentru release that reads declarative language 19.

## 1.18.0

- Pick the repository from a list instead of typing its name. For failed workflow runs you can pick several.
- Typing the name, or owner/name, still works.
- Needs an incentru release that reads declarative language 18.

## 1.17.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.16.0

- Shows which members sign in with a second step, when the token belongs to an owner of the organisation.

## 1.15.0

- Joins "Someone changes team": takes a person out of the teams the colleague in their new team is not in, and adds them to that colleague's teams as an ordinary member. Teams that give administrator rights are given only when you tick them.
- incentru's list of teams now says who was added to each team itself. Members of a team under it no longer show as members of the team above, which may show up once as changes.
- List the people who were added to a team itself.
- Needs an incentru release that reads declarative language 15.

## 1.14.0

- The link opens GitHub's page for a fine-grained token with the organisation and every permission filled in. Such a token works for one organisation only. Classic tokens keep working.
- The connection check names the scope or permission the token lacks, as far as GitHub shows it.
- When a change is refused because the token lacks a permission, the error says where to add it.

## 1.13.0

- Adding someone to a team and taking them out can be undone, and gives back the role they had: member, maintainer or none.
- Before a team change, incentru shows the person's name, the team's name, whether they are in it and their role.
- Set someone's role in a team, or see which one they have.

## 1.12.0

- Joins "Someone is joining": invites the person by email to the organisation and to the teams of a colleague. Teams that give administrator rights are left out: by their name, by an organisation role such as all-repository admin, or through a team above them. GitHub Enterprise Server has no invitations by email, so leave it out of the task there. Undoing cancels the invitation while nobody has accepted it.
- Check which teams give administrator rights.
- List the open invitations and cancel one. An invitation by email can name the teams the person joins.
- Needs an incentru release that reads declarative language 11.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the team in a form from a list instead of typing its name.
- Choose which repositories or security alerts to list from a short menu.

## 1.10.0

- More tasks run without an AI tool: see who has access, remove someone who left, find forgotten pull requests, see failed builds and review security alerts.
- Removing a member and adding or taking someone out of a team show what changes before you agree.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- Watches for routines: workflow runs that failed since yesterday, and pull requests nobody has touched for a month.
- The watches have topics, so the ready-made routines pick them up.

## 1.7.0

- "List members" says whether each member is an owner of the organisation, and Find shows owners as admins.

## 1.6.0

- A watch for routines: open security alerts in your code.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks incentru can run for you, after showing you every change and getting your OK: invite someone to the organisation by email address or GitHub username, add someone to a team, and take someone out of a team.
- Joins the "Someone is leaving" task: shows their teams and removes them from the organisation, which takes away their access to its repositories. Taking them out of each team is a step you can turn on. Neither can be undone; you can turn the removal off.
- An invitation to a GitHub account and adding to a team can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- List the open pull requests, also only those nobody has touched since a day, and the workflow runs that failed.
- List the open security alerts. Secrets found in repositories are never shown, only their type and a link.
- Make a repository public, which always waits for your approval, or private.
- See how a branch is protected, protect a branch, and remove its protection, which always waits for your approval.
- List releases and create them, as drafts unless you ask to publish.
- "List repositories" can list only public or only private repositories, and says each one's default branch.
- Three new ready-made requests: find forgotten pull requests, see what failed in the builds, and review the open security alerts.

## 1.3.0

- incentru can now list your GitHub organisation's members, teams and their members, issues and pull requests, and repositories on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See who has access" and "Invite someone".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with GitHub.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in GitHub, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in GitHub.
- Optional settings show their usual value.

## 1.0.1

- The logo follows the text colour of the page it is shown on.

## 1.0.0

First release.
