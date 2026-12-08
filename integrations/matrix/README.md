# Matrix

Matrix rooms and Synapse users: send messages, invite or remove people, and create or deactivate users.

<!-- generated below: do not edit -->

<a id="matrix"></a>

## Reference

Matrix rooms and Synapse users: send messages, invite or remove people, and create or deactivate users.

Key `matrix`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create a Matrix user for incentru. Make it a Synapse server administrator if it should manage users or add people to rooms.
2. Sign in as that user and copy its access token.
3. Invite the user to the rooms it should send messages to or manage.
4. Give the homeserver address, the token and the server name in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Homeserver address) | url | required | The address of your Matrix homeserver. |
| `access_token` (Access token) | string | required, secret | The access token of the Matrix user incentru acts as. In a Matrix client it is under Settings, Help and About, Advanced. |
| `server_name` (Server name) | string |  | The part after the colon in your Matrix IDs; lets actions take a short user name such as ada instead of @ada:example.org. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify the TLS certificate) | boolean | advanced | Check the server certificate. Leave on unless the server uses a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, when the server certificate is signed by a private authority. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_room` (Add a user to a room) | changes | Makes a user join a room without an invitation. Needs a server administrator. |
| `create_user` (Create a user) | changes | Creates a user, or updates it if it exists. Needs a server administrator. |
| `deactivate_user` (Deactivate a user) | changes | Deactivates a user so that they can no longer sign in. Needs a server administrator. |
| `get_user` (Get a user) | reads | Reads a user's display name, status and email addresses from the homeserver. Needs a server administrator. |
| `invite_to_room` (Invite a user to a room) | changes | Invites a user to a room. Nothing changes if they are already in it. |
| `list_room_members` (List room members) | reads | Lists the users in a room. Needs a server administrator. |
| `list_users` (List users) | reads | Lists the users of the homeserver, a page at a time. Needs a server administrator. |
| `remove_from_room` (Remove a user from a room) | changes | Removes a user from a room. |
| `send_message` (Send a message) | changes | Sends a text message to a room. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `emails`
- identifier: `event_id`, `members`, `next_from`, `room_id`, `user_id`
- organisational: `added`, `admin`, `deactivated`, `found`, `invited`, `removed`, `sent`
- holds text people outside an AI session can write

## Tested with

- Synapse 1.167.0, live
- Synapse 1.166.0, live
- Synapse API Client-Server v3 and Synapse Admin, with fixtures, not live

The compatibility report of each release lists the results with their dates.
