# ntfy

Sends push notifications to ntfy topics, on ntfy.sh or your own server.

<!-- generated below: do not edit -->

<a id="ntfy"></a>

## Reference

Sends push notifications to ntfy topics, on ntfy.sh or your own server.

Key `ntfy`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. For a protected topic, create a ntfy user for incentru, or an access token for an existing one.
2. Give that user write access to the topics incentru should publish to, and no read access.
3. Give the server address and the token, or the username and password, in the connection. Open topics need neither.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url |  | The address of your ntfy server; https://ntfy.sh when empty. |
| `token` (Access token) | string | secret | An access token of the ntfy user to publish as. Use it, or a username and password, when the topic is protected. |
| `username` (Username) | string |  | The ntfy user to publish as, with the password. Leave both empty for open topics or when you use a token. |
| `password` (Password) | string | secret | The password of that user. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test server with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate of the authority that signed the server certificate, when it is not a public one. |

**Actions**

| Action | | What it does |
|---|---|---|
| `send_notification` (Send a notification) | changes | Publishes a notification to a topic, with an optional title, priority, tags and link. |

**Privacy defaults** on this connector's connections

- identifier: `message_id`, `topic`
- organisational: `sent`

## Tested with

- ntfy 2.38.4, live
- ntfy 2.37.2, live

The compatibility report of each release lists the results with their dates.
