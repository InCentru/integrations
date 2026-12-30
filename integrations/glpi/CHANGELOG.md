# Changelog

## 1.8.0

- Start from a script recognises an old script that works with GLPI.
- Needs incentru 0.5.0 or later.

## 1.7.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.6.0

- With an incentru release that finds a typed thing by its tag, a task finds a device by its inventory number when you type it.
- Needs an incentru release that reads declarative language 18.

## 1.5.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.4.0

- Someone with no profile, or with a profile your organisation made, no longer shows as not an administrator, because the list doesn't say what that profile allows.

## 1.3.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups as an ordinary member. Groups for administrators are added only when you tick them, and groups that the directory fills are left as they are.
- Undoing a removal from a group gives back who managed it and who could open tickets for its members.
- Before a group change, incentru shows the name of the group and whether the person is in it.
- Who is in which group is read together with the people, which takes fewer requests.
- See if someone is in a group, and add someone as its manager.
- Needs an incentru release that reads declarative language 15.

## 1.2.0

- Joins "Someone is joining": makes the account with a first password, adds it to the groups of a colleague and gives it a device. Groups with administrator rights are added only when ticked.
- incentru recognises a GLPI server from its address.
- Looking up a person says when the login or address belongs to an account in the trash.
- Undoing "Give a device to a person" and "Take a device back" works when no status was chosen.
- Needs an incentru release that reads declarative language 13.

## 1.1.0

- Every form has plain help under each input, in English and Romanian.
- Choices such as the kind of device, a ticket's status and its urgency show as names.
- Days are picked from a calendar.
- Pick the tickets to hand over from a list instead of typing their numbers.

## 1.0.0

- The first release: tickets, devices, warranties, licences, people and groups in GLPI 11 and 12.
- Jobs that run without an AI tool: hand out and take back devices, check warranties and licences,
  deal with tickets nobody took or touched, log a request, and hand someone's tickets to a colleague.
- Joins "Someone is leaving" and the ready-made reports, and has watches for routines.
