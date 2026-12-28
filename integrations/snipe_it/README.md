# Snipe-IT

Find assets in Snipe-IT, check them out to people and back in, and manage people.

<!-- generated below: do not edit -->

<a id="snipe_it"></a>

## Reference

Find assets in Snipe-IT, check them out to people and back in, and manage people.

Key `snipe_it`, declarative module, version 1.21.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Snipe-IT as an administrator and create a user for incentru under Admin → People, with permission to view assets and users, and to make API keys.
2. Give it more permissions only for what incentru should do: check assets out and in, create assets, or create, edit and delete users. To find licences and consumables running out and to create assets, also let it view licences, consumables, models and status labels.
3. Sign in as that user and open the page with the link by the token field. Click Create New Token, type incentru as the name, click Create and copy the token: Snipe-IT shows it only once.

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
| `asset_moves` (List devices handed out and returned) | reads | Lists assets checked out and in during a period, newest first, the latest up to “How many” each way; says if some were left out. |
| `audits_due` (Find assets due for an audit) | reads | Lists assets overdue or due for audit (within Snipe-IT's warning days), with holder and location. Up to 1000 of each; says if cut. |
| `check_in_asset` (Check in an asset) | changes | Checks an asset back in. Nothing changes if nobody has it. |
| `check_out_asset` (Check out an asset) | changes | Checks an asset out to a person, a place or another asset. |
| `create_assets` (Create assets) | changes | Creates up to 100 assets; IDs come from “List asset models” and “List status labels”. Tags may be empty only if Snipe-IT numbers. Lists failures. |
| `create_user` (Create a person) | changes | Creates a person in Snipe-IT who can have assets checked out to them, and optionally sign in. |
| `delete_user` (Delete a person) | changes | Deletes a person. Snipe-IT refuses while they still have assets, licences or accessories. An administrator can restore them in Snipe-IT. |
| `find_asset` (Find an asset) | reads | Finds an asset by its tag or id and returns its model, status and who has it. |
| `find_user` (Find a person) | reads | Finds the person whose username or email is the one given. |
| `list_assets` (List assets) | reads | Lists assets, optionally those matching a search text, a page at a time. |
| `list_licences` (List software licences) | reads | Lists software licences with seats, free seats and expiry, 100 a page; “Expires by” reads up to 2000, soonest first. No product keys. |
| `list_models` (List asset models) | reads | Lists the asset models, such as a laptop model, with their IDs, 100 a page. “Create assets” needs a model ID. |
| `list_status_labels` (List status labels) | reads | Lists asset status labels with ID and type (deployable, pending, undeployable or archived). “Create assets” needs a status ID. |
| `list_user_assets` (List the assets of a person) | reads | Lists the assets checked out to one person. |
| `list_users` (List people) | reads | Lists the people in Snipe-IT, a page at a time. |
| `low_consumables` (Find consumables that are running low) | reads | Lists consumables at or below their minimum, reading up to 5000 (says if cut). Counts those with no minimum without judging them. |
| `set_sign_in` (Allow or block sign-in) | changes | Sets whether a person may sign in to Snipe-IT. |
| `warranties_ending` (Find warranties that end soon) | reads | Lists assets whose warranty ends by a day (expired too if “From” is empty), soonest first, at most 500. Skips unknown ends. Says if cut. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `assigned_username`, `device`, `email`, `from`, `handed_out`, `last_login`, `name`, `returned`, `to`
- identifier: `asset_id`, `asset_tag`, `assigned_to_id`, `consumable_id`, `licence_id`, `location_id`, `model_id`, `model_number`, `previous_holder_id`, `serial`, `status_id`, `to_asset_id`, `user_id`, `username`
- text: `reason`
- organisational: `admin`, `assets_count`, `assets`, `assigned_type`, `audit`, `can_sign_in`, `category`, `changed`, `checked_in`, `checked_out`, `consumable`, `count`, `created_at`, `date`, `deleted`, `expected_checkin`, `expires`, `found`, `free`, `handed_out_count`, `label`, `last_audit_date`, `licence`, `location`, `manufacturer`, `minimum`, `model`, `more`, `next_audit_date`, `next_offset`, `not_judged`, `previous_holder_type`, `purchase_date`, `remaining`, `returned_count`, `seats`, `supplier`, `terminates`, `total`, `two_step`, `type`, `updated_at`, `warranty_expires`, `was_checked_out`
- recommended preset for new connections: `hide-personal`

## Tested with

- Snipe-IT 8.8.6, live
- Snipe-IT 8.7.2, live
- Snipe-IT API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
