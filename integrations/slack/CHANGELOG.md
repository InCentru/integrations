# Changelog

## 1.16.0

- Start from a script recognises an old script that works with Slack.
- Needs incentru 0.5.0 or later.

## 1.15.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.14.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.13.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.12.0

- What Slack doesn't tell about an account is left out instead of shown as no, such as the role of a deactivated person.

## 1.11.0

- Schedule an announcement from a form: pick the channel, write the message and choose the day and time. It first shows the messages already waiting in that channel.
- Undoing a scheduled message now cancels it.
- Needs an incentru release that reads declarative language 14.

## 1.10.0

- The link opens Slack's page for a new app with the name and every permission filled in.
- The connection check names the scopes the app lacks.
- Shorter setup steps, which say what each permission is for.

## 1.9.0

- Joins "Someone is joining": the day after, when the new person is in Slack, adds them to the channels of a colleague that the bot is in. It makes no account: invite the person to Slack, or let single sign-on do it.
- Joins "Someone is leaving": takes the person out of every channel the bot is in, except the general one, which Slack does not allow.
- List a person's channels that the bot is in.
- Waits and tries again when Slack asks it to slow down.
- Needs an incentru release that reads declarative language 11.

## 1.8.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the channel and the person in a form from a list instead of typing an ID.

## 1.7.0

- Three tasks now run without an AI tool: add someone to a channel, start a project channel, and list quiet channels.
- New task: archive a channel.
- Routines can look for new admins.
- Before someone is added to or removed from a channel, incentru shows the channel's name. Both can be undone, and undoing a new channel archives it.

## 1.6.0

- New action: list the workspace's people, with the users:read scope.
- Find lists Slack's people, with their email address (with users:read.email), whether each is an admin, uses two-step sign-in or is deactivated, and the private channels the app is in (with groups:read). A connection without these scopes is still indexed for public channels.
- Listing channels without the scope it needs says that the connection may not list them.

## 1.5.0

- "Post an announcement" is now a task incentru can run for you: pick the channel, write the message and an optional title, and incentru posts it after showing it to you and getting your OK.
- Joins the "Send an announcement" task: incentru posts the message, with the title in bold on the first line, in the channel you give under "Channel for announcements" in the connection's advanced settings. Leave that empty to keep Slack out of announcements.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Your AI can now schedule a message for later, list the messages it scheduled and cancel one.
- It can find the channels nobody has written in for a while, and archive a channel after showing you which one. Only a person can unarchive it, in Slack.
- It can change a channel's topic and description, and list who is in a channel.
- Finding quiet channels needs the channels:history scope (groups:history for private channels), and names in the member list need users:read. Add them to your Slack app and reinstall it. Everything else works with the scopes you have.

## 1.3.0

- incentru can now list your Slack public channels on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "Post an announcement" and "Add someone to a channel".

## 1.0.3

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.2

- Says in one plain sentence what an AI can do with Slack.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in Slack, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Slack.
- Optional settings show their usual value.

## 1.0.0

First release.
