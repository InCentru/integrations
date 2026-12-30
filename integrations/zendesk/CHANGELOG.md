# Changelog

## 1.26.0

- Start from a script recognises an old script that works with Zendesk.
- Needs incentru 0.5.0 or later.

## 1.25.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.24.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.23.0

- Pick the group from a list when you search or assign tickets, instead of typing its name.
- Assigning tickets to a group finds it in accounts with more than 100 groups.
- Needs an incentru release that reads declarative language 18.

## 1.22.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.21.0

- Customers are marked as people outside your organisation, so they are not counted among those who have access. Agents and admins are.
- Shows which agents and admins sign in with a second step.
- When Zendesk doesn't say whether someone is suspended, or what their role is, that is left out instead of shown as no.

## 1.20.0

- Joins "Someone changes team": adds an agent to the groups the colleague in their new team is in, then takes them out of the groups the colleague is not in. Groups for administrators are added only when you tick them.
- Pick a group from a list where you had to type its number.
- Before a group change, incentru shows the names of the person and the group, and says when unsolved tickets lose their assignee.
- List a group's members, and see if someone is in a group.
- Undoing a removal also makes the group their default again when it was.
- Groups show up in search. Deleted groups are left out of the list of groups.
- When Zendesk asks to slow down, incentru waits and tries again.

## 1.19.0

- Tickets that Zendesk archives are no longer noted as removed.
- Needs an incentru release that reads declarative language 15.

## 1.18.0

- The account address can also be an http address on this computer (127.0.0.1 or localhost); every other address must be https.

## 1.17.0

- The connection check says whether the account can manage users and groups.
- A link opens the Admin Center.
- incentru recognises a Zendesk account from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.16.0

- Suspending or unsuspending someone changes nothing when they already are so. Undoing "Someone is leaving" no longer lets in someone who was suspended before.

## 1.15.0

- Joins "Someone is joining": makes the account, as an agent when the colleague is an agent or an administrator, and adds it to their groups. Zendesk emails the person how to sign in. Administrator rights are not copied.
- List an agent's groups, add an agent to a group and take them out, and delete a user.
- Creating a user can be undone.
- Needs an incentru release that reads declarative language 11.

## 1.14.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the ticket or the article in a form from a list instead of typing its id.

## 1.13.0

- "Log a request" and "Stop a spam sender" run without an AI tool.
- "Stop a spam sender" suspends customers only, not agents or admins, and can be undone.

## 1.12.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.11.0

- Watches for routines: agent and admin accounts nobody has used for 90 days, and bad satisfaction ratings in the last 7 days.
- "List all users" can list only agents and admins.
- The watches have topics, so the ready-made routines pick them up.

## 1.10.0

- The ready-made reports show the tickets opened and solved in the period, the tickets waiting now and the oldest open tickets, next to the satisfaction ratings.
- Search tickets can list the oldest tickets first.

## 1.9.0

- A watch for routines: tickets that have waited over a day for an answer.

## 1.8.0

- A watch for routines: people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.7.0

- Tasks incentru can run for you, after showing you every change and getting your OK: hand someone's unsolved tickets to a colleague, close the solved tickets, list the tickets waiting for some days, and list a period's bad ratings with their comments.
- Joins the "Someone is leaving" task: hands their unsolved tickets to the person who takes over and suspends their account, which can be undone.
- Joins the "Make a report" task with the good and bad ratings of the period.
- Needs an incentru release that reads declarative language 6.

## 1.6.0

- incentru can now list your Zendesk tickets, customers and agents, and help center articles on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Three new requests, "List all tickets", "List all users" and "List all help articles", read the whole account page by page.

## 1.5.0

- Searches tickets by status, assignee, group, tag, how long since they changed or words in them, and lists views, a view's tickets and the agent groups.
- Assigns, tags and untags up to 100 tickets at a time, and checks the background job Zendesk runs for it.
- Merges tickets and closes solved tickets for good, after you approve each time.
- Lists macros and applies one to a ticket.
- Lists satisfaction ratings, and searches, reads and archives help center articles.
- Two new requests: "Follow up stale tickets" and "Look at bad ratings".

## 1.4.1

- Shows the changes it asks you to approve in Romanian too.

## 1.4.0

- Connects with a Zendesk OAuth client, using its identifier and secret, instead of an API token: Zendesk stops accepting API tokens on 30 April 2027. Connections made with an email address and API token keep working until then; to move one, add an OAuth client in Zendesk and give its identifier and secret.
- The setup steps explain how to add the OAuth client.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Summarise a ticket" and "Answer a ticket".

## 1.0.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.
- Ticket text reaches your AI as a short summary once you set up a local model for summaries; until then it stays hidden.

## 1.0.3

- Says in one plain sentence what an AI can do with Zendesk.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Zendesk.
- When the connection test fails, it says what went wrong and what to change in Zendesk.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Zendesk's own mark.

## 1.0.0

First release.
