# Matrix

Send messages to Matrix rooms, find quiet rooms, invite or remove people, and add or deactivate users on a Synapse server.

<!-- generated below: do not edit -->

<a id="matrix"></a>

## Reference

Send messages to Matrix rooms, find quiet rooms, invite or remove people, and add or deactivate users on a Synapse server.

Key `matrix`, declarative module, version 1.13.0, published by incentru. Capabilities: test.

**Setup**

1. Create a Matrix user for incentru. Make it a server administrator (Synapse) if it should manage users or add people to rooms.
2. Sign in as that user in a Matrix client such as Element, open Settings → Help & About, scroll to the bottom, expand Access Token and copy it. Do not sign out of that session afterwards.
3. Invite the user to the rooms it should send messages to or manage.
4. Paste the homeserver address, the token and the server name here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Homeserver address) | url | required | The address of your Matrix homeserver, as clients connect to it. |
| `access_token` (Access token) | string | required, secret | The access token of the Matrix user incentru acts as. Keep it secret: it works like that user's password. |
| `server_name` (Server name) | string |  | The part after the colon in your Matrix IDs. It lets actions accept a short user name such as ada instead of @ada:example.org. |
| `announcement_channel` (Room for announcements) | string | advanced | The room the "Send an announcement" task posts in: its ID, such as !abc123:example.org, or its address, such as #general:example.org. Invite the incentru user to that room first. Leave it empty to leave Matrix out of announcements. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, when the server certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_room` (Add a user to a room) | changes | Makes a user join a room without an invitation. Needs a server administrator. |
| `create_user` (Create a user) | changes | Creates a user. Refuses a Matrix ID or an email address that is taken. Needs a server administrator. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user so that they can no longer sign in. Needs a server administrator. |
| `find_user_by_email` (Find a user by email) | reads | Finds the user an email address belongs to. Needs a server administrator. |
| `get_room` (Get a room) | reads | Reads one room: name, address, topic, number of members, and whether it is public and encrypted. Needs a server administrator. |
| `get_user` (Get a user) | reads | Reads a user's display name, status and email addresses from the homeserver. Needs a server administrator. |
| `invite_to_room` (Invite a user to a room) | changes | Invites a user to a room. Nothing changes if they are already in it. |
| `list_room_members` (List room members) | reads | Lists the users in a room. Needs a server administrator. |
| `list_rooms` (List rooms) | reads | Lists the rooms of the homeserver, a page at a time, with their name, address and number of members. Needs a server administrator. |
| `list_user_rooms` (List a user's rooms) | reads | Lists up to 500 rooms a user has joined, with their name, address and number of members, and whether the account incentru uses is in them, so it can invite others; those come first. Needs a server administrator. |
| `list_users` (List users) | reads | Lists the users of the homeserver, a page at a time. Needs a server administrator. |
| `quiet_rooms` (Find quiet rooms) | reads | Shows each room's last message time (joins don't count; none when nobody wrote or old messages were deleted), private chats too, longest silent first per page. An empty page may not be last. Needs a server admin. |
| `remove_from_room` (Remove a user from a room) | changes | Removes a user from a room. |
| `send_message` (Send a message) | changes | Sends a text message to a room. |
| `set_room_topic` (Change a room's topic) | changes | Changes the topic of a room, shown under its name; an empty one clears it. The account must be in the room and allowed to change it. |
| `update_user` (Change a user) | changes | Changes a user's display name, email address, password or administrator rights. What is not given stays as it is. Needs a server administrator. |

**Privacy defaults** on this connector's connections

- personal: `alias`, `display_name`, `emails`, `name`, `previous_display_name`, `previous_emails`
- identifier: `event_id`, `login`, `members`, `next_from`, `room_id`, `user_id`
- text: `error`, `topic`
- organisational: `added`, `admin`, `can_invite`, `changed`, `checked`, `created`, `deactivated`, `encrypted`, `failed`, `found`, `invited`, `last_message`, `last_seen`, `locked`, `member_count`, `more`, `previous_admin`, `public`, `removed`, `sent`, `updated`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Synapse 1.167.0, live
- Synapse 1.166.0, live
- Synapse API Client-Server v3 and Synapse Admin, with fixtures, not live

The compatibility report of each release lists the results with their dates.
