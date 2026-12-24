# ntfy

Send push notifications to phones and computers through ntfy.

<!-- generated below: do not edit -->

<a id="ntfy"></a>

## Reference

Send push notifications to phones and computers through ntfy.

Key `ntfy`, declarative module, version 1.5.0, published by incentru. Capabilities: test.

**Setup**

1. Open topics need no sign-in: leave the token, username and password empty.
2. For a protected topic, use a ntfy user for incentru. On your own server, an administrator adds users with the ntfy user command.
3. Give that user write-only access to the topics incentru should publish to.
4. Sign in to the ntfy web app as that user, open Account, and under Access tokens click Create access token. Copy it, because ntfy shows it only once.
5. Paste the token here, or enter the username and password instead. Leave the server address as it is for ntfy.sh.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url |  | The address of your ntfy server. Leave as it is to use the public ntfy.sh; only change it for your own server. |
| `token` (Access token) | string | secret | A token of the ntfy user to publish as. Use it, or a username and password, when the topic is protected. Leave empty for open topics. |
| `username` (Username) | string |  | The ntfy user to publish as, with the password. Leave both empty for open topics or when you use a token. |
| `password` (Password) | string | secret | The password of that ntfy user. |
| `announcement_channel` (Topic for announcements) | string | advanced | The topic the "Send an announcement" task publishes to: just its name, such as announcements. Leave it empty to leave ntfy out of announcements. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate of the authority that signed the server certificate, when it is not a public one. |

**Actions**

| Action | | What it does |
|---|---|---|
| `send_notification` (Send a notification) | changes | Publishes a notification to a topic, with an optional title, priority, tags and link. |

**Privacy defaults** on this connector's connections

- identifier: `message_id`, `topic`
- organisational: `sent`
- recommended preset for new connections: `hide-personal`

## Tested with

- ntfy 2.38.4, live
- ntfy 2.37.2, live

The compatibility report of each release lists the results with their dates.
