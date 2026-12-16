# Changelog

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
