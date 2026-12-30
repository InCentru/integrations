# Changelog

## 1.16.0

- Start from a script recognises an old script that works with Matrix, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.15.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.14.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.13.0

- Shows when each person last used the server, with Synapse 1.92 or newer.
- What the server doesn't tell about an account is left out instead of shown as no.

## 1.12.0

- The connection check says when the account is not a server administrator, and what it can't do then.

## 1.11.0

- Changing a user writes only what is different, and the answer says whether anything changed.
- The answer gives the earlier name, email addresses and administrator rights, so that you can put them back.

## 1.10.0

- Joins "Someone is joining": makes the account with a first password and invites it to the rooms of a colleague that incentru is in. Making it a server administrator is a choice of its own, off unless you turn it on. Undoing deactivates the account; its Matrix ID stays taken.
- Creating a user refuses a Matrix ID or an email address that is taken. Before, it changed the existing account, its password included. To change an account, use the new action "Change a user".
- List a user's rooms, and find a user by email.
- Needs an incentru release that reads declarative language 11.

## 1.9.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person and the room in a form from a list instead of typing an ID.

## 1.8.0

- Every task now runs without an AI tool: send a message to a room, see who is in a room, deactivate someone who left, and find the rooms nobody uses.
- "Someone is leaving" can also deactivate the person's Matrix account. It cannot be undone, so the step starts turned off.

## 1.7.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.6.0

- A watch for routines: people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Joins the "Send an announcement" task: incentru posts the message, with the title on the first line, in the room you give under "Room for announcements" in the connection's advanced settings, after showing it to you and getting your OK. Leave that empty to keep Matrix out of announcements.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Your AI can now find the rooms nobody has written in for a while. This needs a server administrator.
- It can show a room's details and change its topic.

## 1.3.0

- incentru can now list your Matrix users and rooms on this computer, so you can find them and see what changed. Lists users with their locked and creation details and adds a "List rooms" action. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "Post an announcement" and "See who is in a room".

## 1.0.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.3

- Says in one plain sentence what an AI can do with Matrix.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Matrix.
- When the connection test fails, it says what went wrong and what to change in Matrix.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Matrix's own mark.

## 1.0.0

First release.
