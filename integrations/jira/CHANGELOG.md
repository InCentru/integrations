# Changelog

## 1.11.0

- Start from a script recognises an old script that works with Jira, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.10.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.9.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.8.0

- The connection check names the permissions the account lacks for issues, versions and moving issues.
- The setup says which kind of API token to choose: one with scopes doesn't work.
- incentru recognises a Jira Cloud site from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.7.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the issue or the project in a form from a list instead of typing its key.
- Choose the version status, and how a fix version is set, from a short menu.

## 1.6.0

- Two tasks now run without an AI tool: assign the issues of a project that nobody has picked up, and find issues nobody has touched.
- New tasks: see someone's open issues, see what is left in a version, and move an issue to another status. Each change is shown first and can be undone.
- The reports have a section for Jira: issues opened, closed, open now and past their due date.
- Routines can look for issues past their due date, and for issues nobody has picked up for 3 days.
- "Search issues" also gives each issue's priority and due date.
- New action: count issues.
- Before issues are assigned, incentru shows the person's name instead of their account id.

## 1.5.0

- Change up to 100 issues at once: assign them, move them to another status, or set their fix version. The result lists every issue Jira refused, with the reason.
- Move issues to another project, and check how far the move is. The account needs Jira's global permission Make bulk changes for it.
- List, read, create and release a project's versions.
- Searching issues now also gives their fix versions.
- Two new ready-made requests: find issues nobody has touched, and write release notes for a version.

## 1.4.0

- incentru can now list your Jira issues and projects on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- New action: list projects.
- Searching issues now also gives the dates an issue was created and updated, its reporter, its project and the status category.

## 1.3.2

- Shows the changes it asks you to approve in Romanian too.

## 1.3.1

- Corrects some of the Romanian wording.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Summarise my open issues" and "Summarise today's new issues".

## 1.0.4

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with Jira.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Jira, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Jira.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Jira's own mark.

## 1.0.0

First release.
