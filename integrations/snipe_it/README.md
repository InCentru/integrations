# Snipe-IT

Assets and people in Snipe-IT: find and list assets, check them in and out, and manage people.

<!-- generated below: do not edit -->

<a id="snipe_it"></a>

## Reference

Assets and people in Snipe-IT: find and list assets, check them in and out, and manage people.

Key `snipe_it`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create a Snipe-IT user for incentru with permission to view and check out assets, and to create and edit users if those actions are used.
2. Signed in as that user, open the account menu, choose Manage API Keys and create a personal token.
3. Give the server address and the token in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address of your Snipe-IT server, without /api. |
| `api_key` (API key) | string | required, secret | A personal API token of the Snipe-IT user incentru acts as, made under the account menu, Manage API Keys. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Turn off only for a test server with a self-signed certificate; on when empty. |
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
| `set_sign_in` (Allow or block sign-in) | changes | Sets whether a person may sign in to Snipe-IT. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `email`, `name`
- identifier: `asset_id`, `asset_tag`, `assigned_to_id`, `serial`, `user_id`, `username`
- organisational: `assets_count`, `assigned_type`, `can_sign_in`, `checked_in`, `checked_out`, `found`, `model`, `next_offset`, `was_checked_out`

## Tested with

- Snipe-IT 8.8.6, live
- Snipe-IT 8.7.2, live
- Snipe-IT API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
