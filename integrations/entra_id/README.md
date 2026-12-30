# Entra ID

Find and add people in Microsoft Entra ID, switch accounts on or off, change their groups and give out licences. See who signed in and when, invite guests, make groups, and see and change who has an administrator role.

## Setup

A script does most of the setup. You run it yourself in Azure Cloud Shell, which needs an Azure subscription; the setup steps below give the line to paste. One run covers both Microsoft 365 and Entra ID. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Microsoft's commands. It has not been run against a real organisation.

## Permissions

The app signs in with its own Microsoft Graph application permissions, granted with admin consent. Add only the ones for the parts you use: an action whose permission is missing fails on its own and the rest keep working. The connection test shows which parts are allowed.

| For | To look | To change |
|---|---|---|
| Accounts | `User.Read.All` | `User.ReadWrite.All` |
| Passwords | | `User-PasswordProfile.ReadWrite.All` |
| Deleted accounts | `User.Read.All` | `User.DeleteRestore.All` |
| Guests | `User.Read.All` | `User.ReadWrite.All` |
| Sign-ins | `AuditLog.Read.All` | |
| Sign-in methods | `UserAuthenticationMethod.Read.All` | `UserAuthenticationMethod.ReadWrite.All` |
| Signing people out | | `User.RevokeSessions.All` |
| Groups and their members | `GroupMember.Read.All` | `GroupMember.ReadWrite.All` |
| Making, changing and deleting groups, and their owners | `GroupMember.Read.All` | `Group.ReadWrite.All` |
| Deleted groups | `Group.Read.All` | `Group.ReadWrite.All` |
| The groups of a person | `Directory.Read.All` | |
| Administrator roles | `Directory.Read.All` | `RoleManagement.ReadWrite.Directory` |
| Devices | `Directory.Read.All` | `Device.ReadWrite.All` |
| Licences | `LicenseAssignment.Read.All` | `User.ReadWrite.All` or `LicenseAssignment.ReadWrite.All` |
| Apps, and when their secrets end | `Application.Read.All` | |

A permission to change something also allows looking at it, except for licences: `User.ReadWrite.All` gives them out but can't list them. `Directory.Read.All` is also what "Someone is joining" needs to give a new person the groups of a colleague.

Resetting the password of an administrator, or changing, disabling or deleting one, also needs a directory role for the app, such as User Administrator. Adding people to groups that can hold administrator roles needs `RoleManagement.ReadWrite.Directory`, which can make anyone an administrator.

## What Microsoft limits

- **Sign-ins** need Entra ID P1 or P2. Without it, the two lists say so.
- **Who can switch a role on when needed** shows with Entra ID P2 and the permission `RoleEligibilitySchedule.Read.Directory`. Without them the list has only the roles people always have.
- **Deleted people, security groups and Microsoft 365 groups** can be restored for 30 days. A person comes back with their groups and licences.
- **Distribution lists and mail-enabled security groups** can be changed only in Exchange.
- **Accounts and groups from a local Active Directory** are changed there. Signing the person out still works.
- **Devices:** an app can block and unblock only Windows devices.
- **Signing out** ends the sessions within minutes, but an app that is open can go on working for up to an hour. To keep somebody out, disable the account too.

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

Key `entra_id`, declarative module, version 1.25.0, published by incentru. Capabilities: test, discover, classify, search.

**Setup**

1. The quickest way is a script that you run yourself in Azure Cloud Shell, which needs an Azure subscription. It asks what incentru may do, makes the app registration and its client secret, and shows the page where the permissions are accepted. Accepting them takes a Global Administrator or a Privileged Role Administrator. One run also covers Microsoft 365, with the same app. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.azure.com, choose Bash and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/53b65802fcf029d0a3c307645bb8605859e14457/setup/microsoft.sh -o incentru.sh && bash incentru.sh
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
| `add_group_owner` (Add a group owner) | changes | Makes somebody an owner of a group, who may change it and its members. |
| `app_secrets` (List app secrets and certificates) | reads | Lists app registrations' client secrets and certificates, soonest to end first, from up to 10000 apps. Needs Application.Read.All. |
| `assign_license` (Assign a licence) | changes | Gives a user a licence plan. |
| `compare_group_members` (Compare group members) | reads | Compares a list of people with who is in a group now: who is missing and who is too many. Changes nothing. |
| `create_group` (Create a group) | changes | Creates a security group or a Microsoft 365 group (with a mailbox and files) with at least one owner. A name that is already used is refused. |
| `create_user` (Create a user) | changes | Creates a user with an initial password. |
| `delete_group` (Delete a group) | changes | Deletes a security group or a Microsoft 365 group with its mailbox, files and team. It can be restored for 30 days. |
| `delete_user` (Delete a user) | changes | Deletes a user; Entra ID keeps it recoverable for a limited time. |
| `disable_user` (Disable a user) | changes | Stops a user from signing in. An account that is already turned off is left as it is. |
| `enable_user` (Enable a user) | changes | Lets a user sign in. An account that is already turned on is left as it is. |
| `get_deleted` (Get a removed person or group) | reads | Shows a deleted account or group that can still be restored: its name, its address and until when. |
| `get_device` (Get a device) | reads | Shows a computer or phone known to Entra ID: its system, its owners, whether it is on and about when it was last used. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_group_details` (Get group details) | reads | Shows a group: its kind, description, address, who can join, its owners, how many members it has directly, and whether it gives administrator roles. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a user was added to a group directly, with the names of both. |
| `get_person_details` (Get office details) | reads | Shows the job title, department, office, phones, address and manager of a person. |
| `get_person_role` (Check an administrator role) | reads | Shows whether a person holds an administrator role, directly or through a group, and how many others hold it. |
| `get_user` (Get a user) | reads | Reads one user's record, with whether they can sign in and the licence plans they have. |
| `give_admin_role` (Give an administrator role) | changes | Gives somebody an administrator role of Entra ID, for the whole organisation or a part of it. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `invite_guest` (Invite a guest) | changes | Invites somebody from outside by email, so that they can be added to groups and teams. Somebody who already has an account here is left as they are. |
| `last_sign_ins` (Last sign-in of everybody) | reads | Lists when each person last signed in, longest ago first. Empty means that Entra ID has no record: never, or before it began to keep one (successful sign-ins since December 2023, attempts since April 2020). Needs a P1 or P2 licence. |
| `list_admin_roles` (List administrator roles) | reads | Lists the administrator roles of Entra ID, with what each may do. |
| `list_all_group_members` (List everybody inside) | reads | Lists everybody in a group, with the members of the groups inside it, each once. |
| `list_apps` (List apps) | reads | Lists the apps people sign in to, whether each is on and whether people must be assigned to it. Needs Application.Read.All. |
| `list_deleted_groups` (List removed groups) | reads | Lists the groups deleted in the last 30 days, newest first, with the day until which each can be restored. |
| `list_deleted_users` (List removed people) | reads | Lists the accounts deleted in the last 30 days, newest first, with the day until which each can be restored. |
| `list_devices` (List devices) | reads | Lists the computers and phones known to Entra ID, with their owners and about when each was last used. |
| `list_group_members` (List a group's members) | reads | Lists the people and other items that belong to one group. |
| `list_group_owners` (List group owners) | reads | Lists who owns a group and may change it and its members. |
| `list_groups` (List groups) | reads | Lists groups, optionally those whose name or mail starts with a text or match an OData filter. |
| `list_guests` (List guests) | reads | Lists guests, people from outside who were invited: when, whether they accepted and whether their account is on. |
| `list_licenses` (List licences) | reads | Lists the licence plans the tenant has, with how many are in use. |
| `list_role_holders` (List administrators) | reads | Lists who holds an administrator role: people, groups and apps, for the whole organisation or a part of it. It also shows who can switch a role on when needed, if the app may see that. |
| `list_sign_in_methods` (List sign-in methods) | reads | Lists what a person can sign in with: password, phones, authenticator apps, passkeys and more, with when each was added and last used, when Microsoft says it. |
| `list_sign_ins` (List sign-ins) | reads | Lists the latest interactive sign-ins of a person or of everybody, newest first: when, to which app, whether it worked, from which address, place and device. Entra ID keeps them for 30 days with a P1 or P2 licence. |
| `list_user_groups` (List a user's groups) | reads | Lists the groups a user is a direct member of. can_add is false for groups whose members cannot be changed here: dynamic ones, ones synced from a local directory, and mail groups that are not Microsoft 365 groups. admin says that the group can hold administrator roles. |
| `list_users` (List users) | reads | Lists users, optionally those whose name or address starts with a text or match an OData filter. |
| `put_back_group` (Put a group back) | changes | Sets the name, description and visibility of a group to exactly the values given, where an empty description clears it. Undo uses it. |
| `put_back_group_members` (Put back group members) | changes | Adds some people to a group and takes others out in one step. Undo uses it. |
| `put_back_manager` (Put back the manager) | changes | Sets the manager to exactly what is given, none when it is empty. Undo uses it. |
| `put_back_person_details` (Put back office details) | changes | Sets office details to exactly the values given, where an empty text clears the detail. Undo uses it. |
| `remove_group_owner` (Remove a group owner) | changes | Takes the ownership of a group from somebody. The last owner cannot be removed. |
| `remove_guest` (Remove a guest) | changes | Deletes the account of a guest. An account of the organisation itself is refused. |
| `remove_license` (Remove a licence) | changes | Takes a licence plan from a user. |
| `remove_sign_in_method` (Remove a sign-in method) | changes | Removes one way to sign in from a person, such as a lost phone or security key. The password cannot be removed. |
| `restore_group` (Restore a removed group) | changes | Brings back a group deleted in the last 30 days, with its members and owners. |
| `restore_user` (Restore a removed person) | changes | Brings back an account deleted in the last 30 days, with its groups and licences. |
| `set_group_members` (Set group members) | changes | Makes the people in a group exactly the list given: adds who is missing, then takes out who is too many. Groups, devices and apps in it stay. A dynamic or synced group, and an empty list, are refused. |
| `set_manager` (Set the manager) | changes | Sets who a person reports to, or takes their manager away. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `sign_out_everywhere` (Sign out everywhere) | changes | Ends every session of a person, so that all their devices and apps ask them to sign in again. |
| `take_admin_role` (Take an administrator role) | changes | Takes an administrator role from somebody who holds it directly. The last Global Administrator is refused, and a role that comes through a group is only named. |
| `turn_off_device` (Block a device) | changes | Blocks a Windows computer in Entra ID, so that nobody can sign in to the organisation from it. |
| `turn_on_device` (Unblock a device) | changes | Lets people sign in again from a Windows computer that was blocked in Entra ID. |
| `update_group` (Change a group) | changes | Changes the name, the description or who can join a security group or a Microsoft 365 group. |
| `update_person_details` (Change office details) | changes | Changes the job title, department, office, phones or address of a person. Only what is given is changed; empty lists the details to clear. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_link`
- personal: `city`, `detail`, `device`, `displayname`, `email`, `extra`, `group`, `groups`, `job_title`, `jobtitle`, `mail`, `manager`, `members`, `missing`, `mobile`, `name`, `others`, `owners`, `phone`, `place`, `postal_code`, `state`, `street`, `through`, `user`, `username`, `userprincipalname`, `users`
- identifier: `added_ids`, `app_id`, `device_id`, `employee_id`, `group_id`, `id`, `ip`, `key_id`, `manager_id`, `method_id`, `not_added`, `not_removed`, `removed_ids`, `sku_id`, `skuid`, `skupartnumber`, `skus`, `user_id`
- text: `description`, `reason`
- organisational: `accepted`, `accountenabled`, `added`, `admin`, `app`, `assigned`, `assignment_required`, `built_in`, `by_rule`, `can_add`, `changed`, `company`, `compliant`, `consumed`, `count`, `country`, `created`, `createddatetime`, `deleted_on`, `deleted`, `department`, `direct`, `enabled`, `ends`, `fields`, `gives_roles`, `invitation`, `invited`, `isassignabletorole`, `joined`, `kind`, `label`, `last_attempt`, `last_background`, `last_seen`, `last_sign_in`, `last_used`, `left_alone`, `licences`, `managed`, `manager_known`, `member_count`, `member`, `more`, `must_change`, `office`, `ok`, `other_holders`, `people`, `plan`, `publisher`, `removed`, `restore_until`, `result`, `role_id`, `role`, `scope`, `securityenabled`, `sent`, `signed_out`, `switched_on`, `synced`, `system`, `visibility`, `what`, `when_needed_known`, `when`
- recommended preset for new connections: `hide-people`

## Tested with

- Entra ID API Graph v1.0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
