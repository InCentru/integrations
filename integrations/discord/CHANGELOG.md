# Changelog

## 1.10.0

- Start from a script recognises an old script that works with Discord.
- Needs incentru 0.5.0 or later.

## 1.9.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.8.1

- Listing channels works on servers with 500 channels, the most Discord allows. It failed with "cost limit exceeded".

## 1.8.0

- The link opens the form for a new app in Discord, and a ready address adds the bot with the two permissions it needs.

## 1.7.0

- Every form has short labels and plain help, in English and Romanian.

## 1.6.0

- Every task now runs without an AI tool: post an announcement, post a reminder, and list the channels where nobody has written since a date.

## 1.5.0

- Joins the "Send an announcement" task: incentru posts the message in the webhook's channel, with the title in bold on the first line, after showing you the message and getting your OK.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- With a bot token in the connection, lists the server's channels, finds channels where nobody has written for a while, reads one channel, changes a channel's topic and lists the members with their roles. Posting messages still needs only the webhook address.

## 1.3.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.2.0

- Offers ready-made requests to start from, such as "Post an announcement" and "Post a reminder".

## 1.1.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.1.3

- Says in one plain sentence what an AI can do with Discord.

## 1.1.2

- The connection form explains each setting in plain words and says where to find it in Discord.
- When the connection test fails, it says what went wrong and what to change in Discord.
- Optional settings show their usual value.

## 1.1.1

- The logo is now Discord's own mark.

## 1.1.0

First release. The webhook address may also be an http:// address with a port on this machine (127.0.0.1 or localhost), for a local relay or a test server.
