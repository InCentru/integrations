# Slack

Send and schedule Slack messages, find people by email, and create, archive and describe channels and change who is in them.

incentru can archive a channel but not unarchive it: Slack allows that only to people, not to an app's bot.

<!-- generated below: do not edit -->

<a id="slack"></a>

## Reference

Send and schedule Slack messages, find people by email, and create, archive and describe channels and change who is in them.

Key `slack`, declarative module, version 1.7.0, published by incentru. Capabilities: test.

**Setup**

1. Open your Slack apps and create an app for your workspace (Create New App → From scratch).
2. Open OAuth & Permissions → Scopes → Bot Token Scopes → Add an OAuth Scope. Add chat:write to send and schedule messages, users:read.email to find people, users:read to show who is in a channel by name and to list people, channels:read (and groups:read for private channels) to list channels, channels:history (groups:history for private channels) to find quiet channels, and channels:manage (groups:write for private channels) to create, archive and describe channels and change members.
3. Click Install to Workspace (Reinstall after any change to the scopes) and allow it.
4. Copy the Bot User OAuth Token from OAuth & Permissions and paste it here.
5. In Slack, invite the bot to the channels it should post in or manage.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `bot_token` (Bot User OAuth Token) | string | required, secret | The token Slack gives your app's bot when you install the app. It starts with xoxb-. |
| `announcement_channel` (Channel for announcements) | string | advanced | The channel the "Send an announcement" task posts in: its name, such as general, or its ID, such as C0123456789. Invite the bot to that channel first. Leave it empty to leave Slack out of announcements. |
| `base_url` (API address) | url | advanced | Only when Slack gives your workspace another address for its API. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `archive_channel` (Archive a channel) | changes | Archives a channel: nobody can post in it any more, and its messages stay readable and searchable. incentru cannot bring it back: Slack lets only people unarchive a channel. |
| `create_channel` (Create a channel) | changes | Creates a public or private channel. |
| `delete_scheduled_message` (Cancel a scheduled message) | changes | Deletes a message this app scheduled, so it is not sent. Slack refuses when it was already sent or goes out within a minute. |
| `find_user_by_email` (Find a user by email) | reads | Finds the workspace member with an email address. |
| `get_channel` (Get a channel) | reads | Reads one channel: its name, topic and description, whether it is private or archived, how many members it has and whether the bot is in it. |
| `invite_to_channel` (Invite to a channel) | changes | Adds a user to a channel. |
| `list_channel_members` (List a channel's members) | reads | Lists the people and bots in a channel with their names, 100 a page. Without the users:read scope it gives only their IDs, and incomplete is true. |
| `list_channels` (List channels) | reads | Lists channels of the workspace, a page at a time. |
| `list_scheduled_messages` (List scheduled messages) | reads | Lists the messages waiting to be sent that this app scheduled, a page at a time. Messages people scheduled themselves in Slack are not shown. |
| `list_users` (List people) | reads | Lists the workspace's people, with their email addresses when the app has the users:read.email scope, a page at a time. Needs the users:read scope. |
| `quiet_channels` (Find quiet channels) | reads | Shows when somebody last wrote in each channel the bot is in, the longest silent first, 50 channels a page. The bot can read only channels it is in: invite it to the others first. With quiet_since it lists only channels without a message since that day (UTC). last_message leaves out notices such as people joining; it is null when the last 15 entries are all notices or the channel is empty, and last_activity then gives the newest notice. Replies in threads do not count. A new channel can look quiet: created tells when it was made. Channels it could not read are listed under failed. |
| `remove_from_channel` (Remove from a channel) | changes | Removes a user from a channel. |
| `schedule_message` (Schedule a message) | changes | Schedules a message to be posted to a channel later, or as a reply in a thread. Slack accepts times up to 120 days ahead. Until it is sent, people do not see it in the channel; delete_scheduled_message cancels it. |
| `send_message` (Send a message) | changes | Posts a message to a channel, or as a reply in a thread. |
| `set_channel_topic` (Change a channel's topic or description) | changes | Changes the topic of a channel, its description, or both. What is left empty stays as it is. The bot must be in the channel. |

**Privacy defaults** on this connector's connections

- credential: `next_cursor`
- personal: `email`, `name`, `real_name`
- identifier: `channel_id`, `channel`, `id`, `scheduled_message_id`, `ts`, `user_id`
- text: `description`, `error`, `text`, `topic`
- organisational: `archived`, `changed`, `checked`, `created`, `deleted`, `description_changed`, `failed`, `found`, `has_2fa`, `incomplete`, `is_admin`, `is_archived`, `is_bot`, `is_member`, `is_owner`, `is_private`, `last_activity`, `last_message`, `num_members`, `scheduled`, `send_at`, `sent`, `topic_changed`, `updated`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Slack API Web API, with fixtures, not live

The compatibility report of each release lists the results with their dates.
