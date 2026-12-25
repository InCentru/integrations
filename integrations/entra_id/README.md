# Entra ID

Find and add people in Microsoft Entra ID, switch accounts on or off, change their groups and give out licences.

## Setup

A script does most of the setup. You run it yourself in Azure Cloud Shell, which needs an Azure subscription; the setup steps below give the line to paste. One run covers both Microsoft 365 and Entra ID. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Microsoft's commands. It has not been run against a real organisation.

## Permissions

The app signs in with its own Microsoft Graph application permissions, granted with admin consent. Add only the ones for the parts you use: an action whose permission is missing fails on its own and the rest keep working. The connection test shows which parts are allowed.

| For | To look | To change |
|---|---|---|
| Accounts | `User.Read.All` | `User.ReadWrite.All` |
| Passwords | | `User-PasswordProfile.ReadWrite.All` |
| Groups and their members | `GroupMember.Read.All` | `GroupMember.ReadWrite.All` |
| The groups of a person, and who has an administrator role | `Directory.Read.All` | |
| Licences | `LicenseAssignment.Read.All` | `User.ReadWrite.All` or `LicenseAssignment.ReadWrite.All` |
| Apps, and when their secrets end | `Application.Read.All` | |

A permission to change something also allows looking at it, except for licences: `User.ReadWrite.All` gives them out but can't list them. `Directory.Read.All` is also what "Someone is joining" needs to give a new person the groups of a colleague.

Resetting the password of an administrator, or disabling or deleting one, also needs a directory role for the app, such as User Administrator. Adding people to groups that can hold administrator roles needs `RoleManagement.ReadWrite.Directory`, which can make anyone an administrator.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in. Groups that can hold administrator roles are given only when you tick that step. Dynamic groups, groups synced from a local
directory and mail groups that are not Microsoft 365 groups can't be changed here and are left as they are. Licences and apps that
come with a group follow it.

Microsoft gives the members of one group at a time, so with more than 500 groups Microsoft is left out of this task.

<!-- generated below: do not edit -->

<a id="entra_id"></a>

## Reference

Find and add people in Microsoft Entra ID, switch accounts on or off, change their groups and give out licences.

Key `entra_id`, declarative module, version 1.21.0, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. The quickest way is a script that you run yourself in Azure Cloud Shell, which needs an Azure subscription. It asks what incentru may do, makes the app registration and its client secret, and shows the page where the permissions are accepted. Accepting them takes a Global Administrator or a Privileged Role Administrator. One run also covers Microsoft 365, with the same app. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.azure.com, choose Bash and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/39fca28c6b3dffb34b8d21efad75c4003d3ab50c/setup/microsoft.sh -o incentru.sh && bash incentru.sh
3. Copy the whole block the script ends with and paste it into the Client secret field: the app fills in the other fields. If yours doesn't, copy the value of each line into its field: tenant_id is the Directory (tenant) ID, client_id the Application (client) ID, and client_secret the Client secret.
4. Without the script, or without an Azure subscription: open the page with the link by the Application (client) ID field as an administrator who can register applications. Click New registration, type incentru as the name and click Register. Copy the Application (client) ID and the Directory (tenant) ID.
5. Open Certificates & secrets → Client secrets → New client secret, click Add and copy the Value.
6. Open API permissions → Add a permission → Microsoft Graph → Application permissions. To look, add User.Read.All (people), GroupMember.Read.All (groups and their members), Directory.Read.All (the groups of a person, also to give a new person the groups of a colleague), LicenseAssignment.Read.All (licences) and Application.Read.All (apps, and when their secrets end). To change things, also add User.ReadWrite.All (people and their licences), User-PasswordProfile.ReadWrite.All (passwords) and GroupMember.ReadWrite.All (group members). Only to add people to groups that can hold administrator roles: RoleManagement.ReadWrite.Directory.
7. Click Grant admin consent for your organisation. Resetting passwords or disabling administrators also needs a directory role for the app, such as User Administrator.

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
