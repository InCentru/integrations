# Changelog

## 1.18.0

- Start from a script recognises an old script that works with Mattermost, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.17.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.16.1

- Quiet channels are found among up to 10,000 channels of a team. It failed with "cost limit exceeded". From about 650 rows this also needs an incentru newer than 0.4.2.
- A channel that Mattermost gives on two pages is listed once.

## 1.16.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.15.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.14.0

- Shows who signs in with a second step. For everyone else it is left out, because Mattermost doesn't say no.

## 1.13.0

- A link opens Mattermost's bot accounts. A bot account is now the main way to connect. A user's token keeps working.
- The connection check says whether the account can manage users.
- incentru recognises a Mattermost server from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.12.0

- Deactivating an account that already is off changes nothing, and says so. Undoing "Someone is leaving" no longer turns on an account that was off before.
- Deactivating and activating an account undo each other.

## 1.11.0

- Joins "Someone is joining": makes the account with a first password and adds it to the teams and channels of a colleague. Undoing turns the account off; its user name and email address stay taken.
- List a user's teams and channels, find a user by username, and add someone to a team or take them out.
- Needs an incentru release that reads declarative language 11.

## 1.10.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person and the channel in a form from a list instead of typing an ID.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- New action: list every channel on the server, private and archived ones included, with a system administrator's account.
- Find lists private and archived channels next to the public ones, when the account is a system administrator. Other accounts are still indexed for people and public channels.

## 1.7.0

- "Create a user" can be undone: undoing it deactivates the account it made, also when you created it outside a task.
- Needs an incentru release that reads declarative language 9.

## 1.6.0

- A watch for routines: people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks that incentru runs for you after showing every change: post a message in a channel, add someone to a channel, deactivate the account of someone who left, create an account (undoing it deactivates that account), see who is in a channel, and list quiet channels, with a choice to archive them (off unless you turn it on).
- Joins "Someone is leaving": deactivates their account, which can be undone.
- Joins "Send an announcement": posts the title in bold and the message in the channel you choose under "Channel for announcements" in the connection's advanced settings. Leave it empty to keep Mattermost out of announcements.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Your AI can now find the channels where nothing was posted for a while, and archive a channel or restore an archived one, after showing you which.
- It can change a channel's header and purpose, and list who is in a channel and who administers it.
- Listing a team's channels can show the archived ones.

## 1.3.0

- incentru can now list your Mattermost users and the public channels of your teams on this computer, so you can find them and see what changed. Adds the actions List users and List channels of every team. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "Post an announcement" and "Add someone to a channel".

## 1.0.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.3

- Says in one plain sentence what an AI can do with Mattermost.

## 1.0.2

- The connection form explains each setting in plain words and says where to find it in Mattermost.
- When the connection test fails, it says what went wrong and what to change in Mattermost.
- Optional settings show their usual value.

## 1.0.1

- The logo is now Mattermost's own mark.

## 1.0.0

First release.
