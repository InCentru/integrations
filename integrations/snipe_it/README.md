# Snipe-IT

Find assets in Snipe-IT, check them out to people and back in, and manage people.

<!-- generated below: do not edit -->

<a id="snipe_it"></a>

## Reference

Find assets in Snipe-IT, check them out to people and back in, and manage people.

Key `snipe_it`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Snipe-IT as an administrator and create a user for incentru under Admin → People. Give it permission to view and check out assets and to view users, and to create and edit users if incentru should do that.
2. Sign in as that user, click the name at the top right and choose Manage API Keys.
3. Click Create New Token, type incentru as the name and click Create.
4. Copy the token straight away, because Snipe-IT shows it only once. Paste it here with your server's address.
5. To find warranties, audits, licences and consumables and to create assets, also give that user permission to view licences, consumables, models and status labels and to create assets.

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
| `asset_moves` (List devices handed out and returned) | reads | Lists the assets checked out and checked in during a period, from the activity report, newest first. It reads the latest moves each way, up to max; more is true when there were more in the period. |
| `audits_due` (Find assets due for an audit) | reads | Lists the assets whose audit is overdue (the next audit date has passed) or due (it falls within the warning days set in Snipe-IT under Admin → Settings → Notifications), with who has them and where. which picks overdue, due or both. It reads up to 1000 of each; more says that some were left out. |
| `check_in_asset` (Check in an asset) | changes | Checks an asset back in. Nothing changes if nobody has it. |
| `check_out_asset` (Check out an asset) | changes | Checks an asset out to a person. |
| `create_assets` (Create assets) | changes | Creates up to 100 assets, each with an asset tag, a model ID (list_models) and a status ID (list_status_labels), and optionally a name, a serial number, a purchase date and the warranty in months. The asset tag may be empty only when Snipe-IT numbers assets itself (Admin → Settings → Asset Tags). Snipe-IT checks each asset on its own: created lists those it made, failed the others with the reason, such as a tag that is already used. |
| `create_user` (Create a person) | changes | Creates a person in Snipe-IT who can have assets checked out to them, and optionally sign in. |
| `find_asset` (Find an asset) | reads | Finds an asset by its tag and returns its model, status and who has it. |
| `find_user` (Find a person) | reads | Finds the person whose username or email is the one given. |
| `list_assets` (List assets) | reads | Lists assets, optionally those matching a search text, a page at a time. |
| `list_licences` (List software licences) | reads | Lists software licences with their seats, how many are free and when they expire, 100 a page. With expires_before it reads up to 2000 licences and keeps those that expire on or before that day, the soonest first. Product keys are left out. |
| `list_models` (List asset models) | reads | Lists the asset models, such as a laptop model, with their IDs, 100 a page. create_assets needs a model ID. |
| `list_status_labels` (List status labels) | reads | Lists the status labels an asset can have, such as Ready to Deploy, with their IDs and type: deployable, pending, undeployable or archived. create_assets needs a status ID. |
| `list_user_assets` (List the assets of a person) | reads | Lists the assets checked out to one person. |
| `list_users` (List people) | reads | Lists the people in Snipe-IT, a page at a time. |
| `low_consumables` (Find consumables that are running low) | reads | Lists the consumables, such as toner or cables, with as many or fewer left than their minimum quantity. Consumables without a minimum are not judged: not_judged says how many there are. It reads up to 5000; more says that some were left out. |
| `set_sign_in` (Allow or block sign-in) | changes | Sets whether a person may sign in to Snipe-IT. |
| `warranties_ending` (Find warranties that end soon) | reads | Lists the assets whose warranty ends on or before a day, and on or after another when given, the soonest first, at most 500. Without after it includes warranties that have already ended. Assets without a warranty end date (no purchase date or warranty months) are not listed. It reads up to 10000 assets; more says that some were left out. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `assigned_username`, `device`, `email`, `from`, `handed_out`, `last_login`, `name`, `returned`, `to`
- identifier: `asset_id`, `asset_tag`, `assigned_to_id`, `consumable_id`, `licence_id`, `model_id`, `model_number`, `serial`, `status_id`, `user_id`, `username`
- text: `reason`
- organisational: `assets_count`, `assets`, `assigned_type`, `audit`, `can_sign_in`, `category`, `checked_in`, `checked_out`, `consumable`, `count`, `created_at`, `date`, `expires`, `found`, `free`, `handed_out_count`, `label`, `last_audit_date`, `licence`, `location`, `manufacturer`, `minimum`, `model`, `more`, `next_audit_date`, `next_offset`, `not_judged`, `purchase_date`, `remaining`, `returned_count`, `seats`, `supplier`, `terminates`, `total`, `type`, `updated_at`, `warranty_expires`, `was_checked_out`
- recommended preset for new connections: `hide-personal`

## Tested with

- Snipe-IT 8.8.6, live
- Snipe-IT 8.7.2, live
- Snipe-IT API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
