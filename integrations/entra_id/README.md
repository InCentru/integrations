# Entra ID

Find and add people in Microsoft Entra ID, switch accounts on or off, change their groups and give out licences.

<!-- generated below: do not edit -->

<a id="entra_id"></a>

## Reference

Find and add people in Microsoft Entra ID, switch accounts on or off, change their groups and give out licences.

Key `entra_id`, declarative module, version 1.16.0, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. Sign in to the Microsoft Entra admin center as an administrator who can register applications.
2. Open Entra ID → App registrations → New registration, name it incentru, and click Register. Copy the Application (client) ID and the Directory (tenant) ID from the Overview page.
3. Open Certificates & secrets → Client secrets → New client secret, click Add and copy the Value.
4. Open API permissions → Add a permission → Microsoft Graph → Application permissions and add User.ReadWrite.All for the user actions, Group.ReadWrite.All for groups, and Organization.Read.All for licences. Optionally add Application.Read.All, only to list apps and their secrets and certificates. To give a new person the groups of a colleague, also add Directory.Read.All, and RoleManagement.ReadWrite.Directory only to add people to groups that can hold administrator roles.
5. Click Grant admin consent for your organisation. Resetting passwords or disabling administrators also needs a directory role for the app, such as User Administrator.
6. Paste the tenant ID, the client ID and the secret value here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `tenant_id` (Directory (tenant) ID) | string |  | The ID of your Microsoft Entra directory. It is shown on the overview page of the app you registered. |
| `client_id` (Application (client) ID) | string |  | The ID of the app you registered for incentru to sign in as. |
| `client_secret` (Client secret) | string | secret | A secret made for that app. Copy its Value, not its Secret ID. The value is shown only once, and the secret expires on the date you chose. |
| `authority_host` (Sign-in address) | url | advanced | Only for a national or sovereign cloud. Leave as it is for the public cloud. |
| `graph_base` (Microsoft Graph address) | url | advanced | Only for a national or sovereign cloud. Leave as it is for the public cloud. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `app_secrets` (List app secrets and certificates) | reads | Lists app registrations' client secrets and certificates, soonest to end first, from up to 10000 apps. Needs Application.Read.All. |
| `assign_license` (Assign a licence) | changes | Gives a user a licence plan. |
| `create_user` (Create a user) | changes | Creates a user with an initial password. |
| `delete_user` (Delete a user) | changes | Deletes a user; Entra ID keeps it recoverable for a limited time. |
| `disable_user` (Disable a user) | changes | Stops a user from signing in. An account that is already turned off is left as it is. |
| `enable_user` (Enable a user) | changes | Lets a user sign in. An account that is already turned on is left as it is. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user was added to a group directly, with the names of both. |
| `get_user` (Get a user) | reads | Reads one user's record, with whether they can sign in and the licence plans they have. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_apps` (List apps) | reads | Lists the apps people sign in to, whether each is on and whether people must be assigned to it. Needs Application.Read.All. |
| `list_group_members` (List a group's members) | reads | Lists the people and other items that belong to one group. |
| `list_groups` (List groups) | reads | Lists groups, optionally those whose name or mail starts with a text or match an OData filter. |
| `list_licenses` (List licences) | reads | Lists the licence plans the tenant has, with how many are in use. |
| `list_user_groups` (List a user's groups) | reads | Lists the groups a user is a direct member of. can_add is false for groups whose members cannot be changed here: dynamic ones, ones synced from a local directory, and mail groups that are not Microsoft 365 groups. admin says that the group can hold administrator roles. |
| `list_users` (List users) | reads | Lists users, optionally those whose name or address starts with a text or match an OData filter. |
| `remove_license` (Remove a licence) | changes | Takes a licence plan from a user. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_link`
- personal: `displayname`, `group`, `groups`, `jobtitle`, `mail`, `members`, `name`, `user`, `username`, `userprincipalname`, `users`
- identifier: `app_id`, `group_id`, `id`, `key_id`, `sku_id`, `skuid`, `skupartnumber`, `skus`, `user_id`
- organisational: `accountenabled`, `admin`, `app`, `assigned`, `assignment_required`, `can_add`, `changed`, `consumed`, `count`, `createddatetime`, `deleted`, `enabled`, `ends`, `isassignabletorole`, `kind`, `label`, `licences`, `member`, `more`, `must_change`, `plan`, `publisher`, `removed`, `securityenabled`
- recommended preset for new connections: `hide-people`

## Tested with

- Entra ID API Graph v1.0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
