# Snipe-IT

Find assets in Snipe-IT, check them out to people and back in, and manage people.

<!-- generated below: do not edit -->

<a id="snipe_it"></a>

## Reference

Find assets in Snipe-IT, check them out to people and back in, and manage people.

Key `snipe_it`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Snipe-IT as an administrator and create a user for incentru under Admin → People. Give it permission to view and check out assets and to view users, and to create and edit users if incentru should do that.
2. Sign in as that user, click the name at the top right and choose Manage API Keys.
3. Click Create New Token, type incentru as the name and click Create.
4. Copy the token straight away, because Snipe-IT shows it only once. Paste it here with your server's address.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Snipe-IT server, without anything after the host name. |
| `api_key` (API token) | string | required, secret | A personal token Snipe-IT makes for a user. incentru uses it to work with Snipe-IT as that user. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `check_in_asset` (Check in an asset) | changes | Checks an asset back in. Nothing changes if nobody has it. |
| `check_out_asset` (Check out an asset) | changes | Checks an asset out to a person. |
| `create_user` (Create a person) | changes | Creates a person in Snipe-IT who can have assets checked out to them, and optionally sign in. |
| `find_asset` (Find an asset) | reads | Finds an asset by its tag and returns its model, status and who has it. |
| `find_user` (Find a person) | reads | Finds the person whose username or email is the one given. |
| `list_assets` (List assets) | reads | Lists assets, optionally those matching a search text, a page at a time. |
| `list_user_assets` (List the assets of a person) | reads | Lists the assets checked out to one person. |
| `list_users` (List people) | reads | Lists the people in Snipe-IT, a page at a time. |
| `set_sign_in` (Allow or block sign-in) | changes | Sets whether a person may sign in to Snipe-IT. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `assigned_username`, `email`, `name`
- identifier: `asset_id`, `asset_tag`, `assigned_to_id`, `serial`, `user_id`, `username`
- organisational: `assets_count`, `assigned_type`, `can_sign_in`, `checked_in`, `checked_out`, `created_at`, `found`, `model`, `next_offset`, `updated_at`, `warranty_expires`, `was_checked_out`
- recommended preset for new connections: `hide-personal`

## Tested with

- Snipe-IT 8.8.6, live
- Snipe-IT 8.7.2, live
- Snipe-IT API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
