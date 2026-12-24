# Telegram

Send messages, files and polls from a bot of your own to your phone, a group or a channel, and read what people write to it.

## How to connect

Send `/newbot` to [BotFather](https://t.me/BotFather) in Telegram and paste the token it answers with. It is free and one person can do it in a minute. Then open the bot and press Start, or add it to a group, and test the connection: it shows the number of each chat the bot found. Copy the one messages should go to into Chat for messages.

Use a bot only for incentru. Telegram hands a bot's messages to one program at a time, so another program that reads the same bot would get in the way.

## What a bot can't do

- It can't write first to a person who has not pressed Start.
- Telegram gives a bot no list of its chats, no older messages and no list of a group's members. incentru sees the chats somebody wrote in during the last 24 hours, and those written in the connection.
- In a group, a bot sees only commands and answers to it, unless it is an administrator.
- It reads at most the 100 oldest messages of the last 24 hours.
- It can delete a message only within 48 hours.
- People are known by their number. Telegram gives a bot no email address, so they are not joined with the people of your other systems.

## Live tests

The live scenarios have not been run against Telegram: the fixtures follow its documentation. To run them, make a bot and a test group, and make the bot an administrator of the group with every right. The scenarios send, change, pin and delete messages there, rename the group and back, and clear its description.

Put these in a file:

```
TELEGRAM_BOT_TOKEN=...
TELEGRAM_GROUP=-1001234567890
```

Then run:

```
incentru connector test --live --env-file <file> integrations/telegram
```

<!-- generated below: do not edit -->

<a id="telegram"></a>

## Reference

Send messages, files and polls from a bot of your own to your phone, a group or a channel, and read what people write to it.

Key `telegram`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Open BotFather in Telegram and send it /newbot. Give the bot a name, then a username that ends in bot.
2. Copy the token BotFather answers with and paste it here. Use a bot only for incentru: another program that reads the messages of the same bot would get in the way.
3. To get messages on your phone, open your bot at the link BotFather gives and press Start. For a group, add the bot to it. For a channel, add the bot as an administrator.
4. Test the connection. It shows the number of each chat the bot found: copy the one you want into Chat for messages.
5. To pin messages, make invite links or remove people, make the bot an administrator of the group.
6. To stop incentru, send /token to BotFather and choose the bot, which makes a new token, or /deletebot to delete the bot.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `bot_token` (Bot token) | string | required, secret | The token of a bot made for incentru. Who has it can write as the bot, so keep it to yourself. |
| `announcement_channel` (Chat for messages) | string |  | Where the bot writes when you name no chat: a number, or the @name of a public group or channel. Test the connection to see the numbers of the chats the bot found. |
| `chats` (Other chats) | list | advanced | More chats of the bot, by number or @name. Telegram forgets them after a day, so chats written here stay in Find and can be used by name. |
| `api_url` (Telegram API address) | url | advanced | Leave as it is. Telegram always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `close_poll` (Close a poll) | changes | Closes a poll the bot sent and counts the votes. It can't be opened again. |
| `create_invite_link` (Make an invite link) | changes | Makes a link that lets people join a group or channel. The bot must be an administrator who may invite people. |
| `delete_message` (Delete a message) | changes | Deletes a message for everybody in the chat, within 48 hours of sending it. It can't be taken back. |
| `edit_message` (Change a sent message) | changes | Replaces the text of a message the bot sent. The title and the button go too, unless you give them again. |
| `get_chat` (Look at a chat) | reads | Shows a group, a channel or a private chat: its description, how many people are in it, who runs it and what the bot may do there. |
| `let_person_back` (Let a person join again) | changes | Lets a person who was taken out of a group or channel join again. It does not add them. |
| `list_chats` (List chats) | reads | Lists the chats the bot knows: those in the connection, and those somebody wrote in, or added the bot to, in the last 24 hours. Telegram gives a bot no full list. |
| `pin_message` (Pin a message) | changes | Puts a message at the top of a chat. In a group the bot must be an administrator who may pin messages. |
| `recent_messages` (Read recent messages) | reads | Reads what people wrote to the bot, or in its groups, in the last 24 hours, the newest first. In a group the bot sees only commands and answers to it, unless it is an administrator. Telegram gives at most the 100 oldest messages of that time, and nothing older. |
| `remove_person` (Take a person out) | changes | Takes a person out of a group or channel and keeps them from joining again. The bot must be an administrator who may remove people. |
| `revoke_invite_link` (Turn off an invite link) | changes | Turns off an invite link the bot made, so nobody can join with it. It can't be turned on again. |
| `send_file` (Send a file) | changes | Sends a PDF, a ZIP or a picture that is on the web, by its address. Telegram fetches it: up to 5 MB for a picture and 20 MB for a file. |
| `send_message` (Send a message) | changes | Sends a message from the bot to a person who started it, a group or a channel, with an optional title and a button that opens a link. The text is sent as it is written, without formatting. |
| `send_poll` (Ask with a poll) | changes | Asks a question in a chat with 2 to 12 answers people tap. |
| `set_chat_description` (Change a group's description) | changes | Changes the description of a group or channel. The bot must be an administrator who may change its details. |
| `set_chat_title` (Rename a group) | changes | Changes the name of a group or channel. The bot must be an administrator who may change its details. |
| `unpin_message` (Unpin a message) | changes | Takes a message off the top of a chat. The message stays in the chat. |

**Privacy defaults** on this connector's connections

- personal: `person`, `username`
- identifier: `chat_id`, `invite_link`, `link`, `message_id`, `missing`, `pinned_id`, `topic_id`, `user_id`
- text: `pinned_text`, `text`
- organisational: `admins`, `answer`, `answers`, `bot_is_admin`, `bot_may`, `changed`, `chat`, `chats`, `closed`, `count`, `date`, `deleted`, `description`, `edited`, `expires`, `has_topics`, `members`, `messages`, `more`, `note`, `other_program`, `owner`, `people`, `pinned`, `previous`, `question`, `revoked`, `sent`, `type`, `voters`, `votes`, `what`
- holds text people outside an AI session can write
- privacy control **What people write** (`messages`): sets `text`, `pinned_text` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- Telegram API Bot API 10.5, with fixtures, not live

The compatibility report of each release lists the results with their dates.
