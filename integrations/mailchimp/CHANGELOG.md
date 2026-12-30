# Changelog

## 1.11.0

- Start from a script recognises an old script that works with Mailchimp.
- Needs incentru 0.5.0 or later.

## 1.10.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.9.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.8.0

- People in audiences are marked as people outside your organisation, so they are not counted among those who have access.
- Needs an incentru release that reads declarative language 12.

## 1.7.0

- The list of people in every audience says when there are more than 25 audiences, and people in the others are not noted as removed.

## 1.6.0

- The setup says that new Mailchimp keys end after a year, and is shorter.

## 1.5.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the audience, the campaign and the person in a form from a list instead of typing an ID or an address.

## 1.4.0

- Every task now runs without an AI tool, including: see how the last campaign did, who unsubscribed since a date, how big the audiences are, and send a test of a draft to the addresses you type.
- "List who unsubscribed" since a date leaves out people who unsubscribed earlier and were changed since.

## 1.3.0

- Unsubscribe someone as a task with steps: pick the person, see every audience they are subscribed to, then unsubscribe them from all of them. Mailchimp keeps them as unsubscribed, and each one can be undone.
- Is this person subscribed? runs as steps: pick the person and see their status in each audience.

## 1.2.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.1.0

- A watch for routines: audiences where at least 1 in 100 people unsubscribed since the last newsletter.
- List audiences says how many people unsubscribed from each audience since its last newsletter.
- Needs an incentru release that reads declarative language 7.

## 1.0.0

First release.

- Lists audiences and the people in them, finds a person, and shows why people unsubscribed.
- Lists campaigns and shows how a sent campaign did: opens, clicks, bounces and unsubscribes.
- Makes draft campaigns from text or simple HTML, and sends test emails to the addresses you give.
- Sends or schedules a campaign only after you approve it, and unschedules a scheduled one.
- Adds a person as pending, so Mailchimp asks them to confirm, and unsubscribes a person.
- Shows its text in Romanian when the Client is set to Romanian.
