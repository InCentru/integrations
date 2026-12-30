# Changelog

## 1.9.0

- Start from a script recognises an old script that works with Zammad.
- Needs incentru 0.5.0 or later.

## 1.8.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.7.0

- The approval of merging tickets shows the subject of the ticket that is kept, not its internal number.

## 1.6.0

- The check before a change shows the group's name when you picked it, not its number.
- Pick the group a ticket goes back to, and the organisation of a new customer, from a list.
- Needs an incentru release that reads declarative language 18.

## 1.5.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.4.0

- Customers are marked as people outside your organisation, so they are not counted among those who have access. Agents and administrators are.
- Someone with a role your organisation made no longer shows as not an administrator, because the list doesn't say what that role allows.

## 1.3.0

- Joins "Someone changes team": takes an agent out of the groups the colleague in their new team is not in, and adds them to that colleague's groups with the same access. Groups for administrators are added only when you tick them, and roles stay as they are.
- Before a group change, incentru shows the name of the group and the access the person has now.
- See if someone is in a group.
- A number that is both one group's number and another group's name is refused, so the wrong group is never changed.
- Needs an incentru release that reads declarative language 15.

## 1.2.0

- Joins "Someone is joining": makes the account with a first password, the roles of a colleague and the same access to the same groups. Roles that give administrator rights are given only when ticked. Without a colleague the new person is a customer.
- List the roles, and give a person a role or take it back.
- Create a person with a first password and with any roles.
- Looking up a person shows their access in each group.
- incentru recognises a Zammad helpdesk from its address.
- Needs an incentru release that reads declarative language 13.

## 1.1.0

- Every form has plain help under each input, in English and Romanian.
- Choices have names instead of codes, and days are picked from a calendar.
- Pick the tickets to hand over from a list instead of typing their ids.
- "Put a ticket back" takes the name of the group as text: picking one sent its number, which Zammad refuses.

## 1.0.0

- The first release: tickets, customers, agents, groups, organisations and the knowledge base in
  Zammad 7.
- Jobs that run without an AI tool: find customers who wait and reminders that are due, deal with
  tickets nobody took, log a request, close a ticket with a note, and hand someone's tickets to a
  colleague.
- Joins "Someone is leaving" and the ready-made reports, and has watches for routines.
