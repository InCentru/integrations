# Changelog

## 1.18.0

- Start from a script recognises an old script that works with Freshdesk.
- Needs incentru 0.5.0 or later.

## 1.17.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.16.0

- The approval of a hand-over, and of assigning tickets, names the agents and the group instead of showing their numbers.
- Agents can be picked from the list wherever an action takes one.

## 1.15.0

- Contacts are marked as people outside your organisation, and agents as people who work in Freshdesk, so an agent who left shows among those who have access. The list is now called Customers and agents.
- Shows when an agent last signed in.

## 1.14.0

- Tickets that Freshdesk archives are no longer noted as removed.
- When the key may not see the agents, the agents are not noted as removed from the contacts.
- List articles says when there are more than it read.
- Needs an incentru release that reads declarative language 15.

## 1.13.0

- The setup says where Freshdesk shows the key now, and that it asks for a captcha.
- incentru recognises a Freshdesk account from its address.
- Needs an incentru release that reads declarative language 13.

## 1.12.0

- Joins "Someone is leaving": hands the unsolved tickets of an agent, up to 100 at a time, to the agent who takes over. It can be undone. Tickets with a status of your own are not included.
- incentru lists your agents beside your contacts, when the key may see them.
- Find an agent's unsolved tickets, and hand them to another agent.
- Needs an incentru release that reads declarative language 9.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the contact, the ticket or the article in a form from a list instead of typing its id.

## 1.10.0

- "Find tickets nobody has picked up" and "Check a customer's history" run without an AI tool.
- "List the oldest open tickets" can list only the tickets no agent has yet.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- Watches for routines: tickets past their due date, and unhappy satisfaction ratings in the last 7 days.
- Needs an incentru release that reads declarative language 7.

## 1.7.0

- The ready-made reports show the tickets opened in the period, the resolved or closed tickets last changed in the period, the open and pending tickets now and the oldest open tickets, next to the satisfaction ratings.
- Count tickets, and list the oldest open tickets.

## 1.6.0

- Tasks incentru can run for you, after showing you every change and getting your OK: hand one agent's open and pending tickets to a colleague, close the resolved tickets (a step you turn on yourself, since Freshdesk may email the customers; it can be undone), and list the tickets due by a day.
- Joins the "Make a report" task with the happy, neutral and unhappy ratings of the period.
- Needs an incentru release that reads declarative language 6.

## 1.5.0

- incentru can now list your Freshdesk tickets, contacts and knowledge-base articles on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5. Freshdesk gives out at most the 30,000 newest tickets this way.
- Lists contacts a page at a time, and lists every knowledge-base article with its status.

## 1.4.0

- Lists agents and groups.
- Assigns up to 100 tickets at a time, or changes their status or priority, and checks the background job Freshdesk runs for it.
- Lists open and pending tickets that are due on or before a date.
- Lists satisfaction survey ratings with their feedback.

## 1.3.1

- Shows the changes it asks you to approve in Romanian too.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.1.0

- Offers ready-made requests to start from, such as "Answer open tickets" and "Summarise today's tickets".

## 1.0.3

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.
- Ticket text reaches your AI as a short summary once you set up a local model for summaries; until then it stays hidden.
- Knowledge-base articles reach your AI with names hidden.

## 1.0.2

- Says in one plain sentence what an AI can do with Freshdesk.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in Freshdesk.
- When the connection test fails, it says what went wrong and what to change in Freshdesk.
- Optional settings show their usual value.

## 1.0.0

First release.
