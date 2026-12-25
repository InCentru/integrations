# Google Workspace

Manage people, groups, shared files, mail settings and rooms in Google Workspace, from accounts to files shared outside the organisation.

## Setup

A script does most of the setup. You run it yourself in Google Cloud Shell; the setup steps below give the line to paste. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Google's commands. It has not been run against a real organisation.

## Scopes

The service account acts through domain-wide delegation. People, groups and organisational units need the four Directory API scopes in the setup steps. Each other part needs its own scope, added to the same client ID under Security → Access and data control → API controls → Manage Domain Wide Delegation in the Google Admin console. Add only the ones you use: an action whose scope is missing fails on its own and the rest keep working.

| For | Scope | Actions act as |
|---|---|---|
| Files and shared drives | `https://www.googleapis.com/auth/drive` | the file's owner, or the administrator for shared drives |
| Files shared outside the organisation | `https://www.googleapis.com/auth/admin.reports.audit.readonly` | the administrator |
| Storage per person | `https://www.googleapis.com/auth/admin.reports.usage.readonly` | the administrator |
| Giving a person's files to someone else | `https://www.googleapis.com/auth/admin.datatransfer` | the administrator |
| Mail forwarding, delegates and out-of-office | `https://www.googleapis.com/auth/gmail.settings.basic` and `https://www.googleapis.com/auth/gmail.settings.sharing` | the person whose mailbox it is |
| Rooms and other bookable resources | `https://www.googleapis.com/auth/admin.directory.resource.calendar` | the administrator |
| Group settings | `https://www.googleapis.com/auth/apps.groups.settings` | the administrator |
| Sending email | `https://www.googleapis.com/auth/gmail.send` | the address in **Send email as** |

To let incentru only look, allow the four Directory API scopes and the one for rooms with `.readonly` at the end, such as `https://www.googleapis.com/auth/admin.directory.user.readonly`, together with the two `admin.reports` ones. Files and shared drives can be looked at with `https://www.googleapis.com/auth/drive.readonly`. The other parts need their scope as it is in the table, also for only looking.

If you allow fewer scopes than the setup steps list, put the same list in **Allowed scopes**. incentru then asks Google for the `.readonly` form where that is the one you allowed. Leave the field empty when you allowed all of them, with or without the one for sending email.

The connection check asks Google for each scope and names the ones that are missing. After you change the scopes in the Google Admin console, give Google a few minutes before you check again. A scope you took out can still show as allowed for up to an hour.

Turn on the Drive API, the Gmail API, the Admin SDK API and the Groups Settings API in the service account's Google Cloud project.

"Find files shared outside the organisation" reads Google's Drive audit log, which keeps about six months: it shows the latest sharing change of each file, so check a file's shares now with "Show who can open a file" before changing them. Google fills in a day's storage figures two to three days later.

## Send email

Fill in **Send email as** and allow the scope `https://www.googleapis.com/auth/gmail.send`, and reports, alerts and AI tools can send email through this connection. It is off unless you do both: the setup script asks, and the scope is not in the line of the setup steps.

- incentru always sends as the address in **Send email as**. It has to be the own address of an account in your organisation, not a group's or another name for the account. Sent email is in the Sent folder of that mailbox.
- **Google can't limit the scope to one mailbox.** Domain-wide delegation covers the whole organisation, so whoever has the service account key can send email as anyone in it. The scope doesn't let them read any.
- If that is too much, leave this off and connect the one mailbox with incentru's email connection and an app password of that account. That password opens only that mailbox.
- One email carries plain text of up to 200,000 characters and up to 5 files, 3 MB in all.
- Gmail lets one account send 2,000 emails a day, to at most 500 recipients each.

## Groups with administrator rights

"Someone is joining" gives a new person the groups of a colleague. Groups that give administrator rights are a choice of their own there, off unless you turn it on, but incentru knows them only by a name such as "Workspace admins". If a group with another name holds an administrator role in the Google Admin console, or is a member of a group that does, it is added with the ordinary groups. Read the list of groups before you agree, and turn that step off when one of them is in it.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in, as an ordinary member. Groups for administrators are given only when you tick that step. Their organisational unit stays as it
is. Google doesn't tell incentru which groups are dynamic: it refuses to change those, that step fails and the other groups are
still changed.

Google gives the members of one group at a time, so with more than 500 groups Google is left out of this task.

<!-- generated below: do not edit -->

<a id="google_workspace"></a>

## Reference

Manage people, groups, shared files, mail settings and rooms in Google Workspace, from accounts to files shared outside the organisation.

Key `google_workspace`, declarative module, version 1.25.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. The quickest way is a script that you run yourself in Google Cloud Shell, as a super administrator. It asks what incentru may do, makes the service account and its key, and shows what to allow in the Admin console. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.cloud.google.com and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/7d3465a2ab2a685c14a66904b1dec23cee3a28d9/setup/google_workspace.sh -o incentru.sh && bash incentru.sh
3. Copy the whole block the script ends with and paste it into the Service account key field: the app fills in the other fields. If yours doesn't, copy the value of each line into its field: service_account_json is the Service account key, subject the Administrator to act as, scopes the Allowed scopes, and mail_from, if you chose to send email, Send email as.
4. Without the script: choose or create a project in the Google Cloud console and turn on the four APIs incentru uses at once: https://console.cloud.google.com/flows/enableapi?apiid=admin.googleapis.com,drive.googleapis.com,gmail.googleapis.com,groupssettings.googleapis.com
5. Open the page with the link by the Service account key field and click Create service account. Open the account, choose Keys → Add key → Create new key → JSON and save the file. If Google says that making keys is not allowed, an organisation administrator has to lift the policy iam.disableServiceAccountKeyCreation for this project.
6. As a super administrator, open the page with the link by the Administrator to act as field and click Add new. The client ID is the number after client_id in the JSON file. Paste this as the scopes: https://www.googleapis.com/auth/admin.directory.user,https://www.googleapis.com/auth/admin.directory.group,https://www.googleapis.com/auth/admin.directory.group.member,https://www.googleapis.com/auth/admin.directory.orgunit,https://www.googleapis.com/auth/drive,https://www.googleapis.com/auth/admin.reports.audit.readonly,https://www.googleapis.com/auth/admin.reports.usage.readonly,https://www.googleapis.com/auth/admin.datatransfer,https://www.googleapis.com/auth/gmail.settings.basic,https://www.googleapis.com/auth/gmail.settings.sharing,https://www.googleapis.com/auth/admin.directory.resource.calendar,https://www.googleapis.com/auth/apps.groups.settings
7. You can allow less. The first four scopes are people, groups, their members and organisational units, which incentru always needs; with .readonly after each of them it can only look. The others are files and shared drives, files shared outside, storage, giving files to someone, mail settings (two), rooms, and group settings. If you allow less than the whole line, put the same list in Allowed scopes.
8. Only if incentru should send email, such as reports and alerts: add https://www.googleapis.com/auth/gmail.send to the scopes too, and fill in Send email as with the address of the mailbox it comes from. Google can't limit this to one mailbox: whoever has the key can send as anyone in your organisation. What else you can do: https://github.com/InCentru/integrations/blob/main/setup/README.md#send-email
9. Choose an administrator account for incentru to act as. It needs the user and group management privileges for the actions you use.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `service_account_json` (Service account key) | text | secret | The JSON key file of a service account that has domain-wide delegation. Open the file and paste all of it. |
| `subject` (Administrator to act as) | string |  | The email address of the Google Workspace administrator the service account acts for. |
| `customer_id` (Customer ID) | string |  | The ID of your Google Workspace account. Leave it as my_customer to use the account of the administrator above. |
| `domain` (Domain) | string |  | Limits user and group lists to one domain of the account. Empty means all domains. |
| `scopes` (Allowed scopes) | string |  | Only if you allowed fewer scopes than the setup steps list: the same list here, with commas or spaces between. Leave it empty otherwise. |
| `mail_from` (Send email as) | string |  | Only if incentru should send email, such as reports and alerts: the address of the mailbox it comes from. It needs the scope gmail.send, which the setup steps explain. |
| `base_url` (Directory address) | url | advanced | Only to reach the Google Workspace directory through a proxy or a test server. Leave as it is otherwise. |
| `auth_url` (Token address) | url | advanced | Only for a key that names no token address (token_uri), to get tokens through a proxy or a test server. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_mail_delegate` (Give someone access to a person's mailbox) | changes | Lets one person read, send and delete mail in another's Gmail mailbox. Both must be in the organisation. |
| `add_shared_drive_member` (Add someone to a shared drive) | changes | Adds a person or group to a shared drive with a role, or changes the role of someone already in it. Sends no email. |
| `change_file_share` (Change what someone can do with a file) | changes | Changes one share of a Drive file to view, comment or edit. With “Organisation only”, a link anyone can open becomes a domain-only one with the same role. |
| `create_room` (Add a room) | changes | Adds a room people can book in Google Calendar. |
| `create_user` (Create a user) | changes | Creates a user with a name and an optional initial password. |
| `delete_room` (Delete a room) | changes | Deletes a room or other calendar resource. Bookings of it are lost. |
| `delete_user` (Delete a user) | changes | Deletes a user; Google keeps the account recoverable for a limited time. |
| `find_outside_members` (Find group members from outside the organisation) | reads | Lists a group's members whose email address is not in the organisation's domains. |
| `find_shared_files` (Find files shared outside the organisation) | reads | Finds files shared by link, publicly or outside, in about six months of Drive's audit log: each file's latest change, not current shares. Needs the audit scope. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_group_settings` (Show a group's settings) | reads | Shows who may post to a group, join it and see its members and posts, and whether outsiders may be members. |
| `get_mail_settings` (Show a person's mail forwarding, delegates and out-of-office) | reads | Shows a person's mail forwarding and forwarding addresses, mailbox delegates and out-of-office reply. Needs the Gmail settings scopes. |
| `get_room` (Show a room) | reads | Shows one room or other calendar resource. |
| `get_transfer` (Check a file transfer) | reads | Shows how far a file transfer has got. |
| `get_user` (Get a user) | reads | Reads one user's full record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group; does nothing if they are already a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_file_shares` (Show who can open a file) | reads | Shows a Drive file's name and owner and everyone it is shared with: people, groups, the whole domain, or anyone with the link. |
| `list_group_members` (List who is in a group) | reads | Lists a group's members and their role (owner, manager or member). Long lists come in pages. |
| `list_groups` (List groups) | reads | Lists the groups of the account or domain, or the groups one user belongs to. |
| `list_org_units` (List organisational units) | reads | Lists the organisational units of the account. |
| `list_rooms` (List rooms and other bookable resources) | reads | Lists the rooms and other calendar resources people can book, with their capacity, building and floor. |
| `list_shared_drive_members` (List who is in a shared drive) | reads | Lists the members of a shared drive and their roles: organizer (manager), fileOrganizer (content manager), writer, commenter, reader. |
| `list_shared_drives` (List shared drives) | reads | Lists the organisation's shared drives, with their IDs and who may open their files. Needs the drive scope. |
| `list_users` (List users) | reads | Lists the users of the account or domain, optionally narrowed by a search query or an organisational unit. |
| `move_user` (Move a user) | changes | Moves a user to another organisational unit. |
| `remove_file_share` (Stop sharing a file with someone) | changes | Removes one share of a Drive file: a person, a group, the domain, or the link anyone can open. |
| `remove_mail_delegate` (Take away someone's access to a person's mailbox) | changes | Removes a delegate from a person's Gmail mailbox. |
| `remove_shared_drive_member` (Remove someone from a shared drive) | changes | Removes a person or group from a shared drive. They lose access to its files unless they are shared with them another way. |
| `restore_out_of_office` (Put back a person's out-of-office reply) | changes | Puts a person's out-of-office reply back as it was: its text, days, who gets it and whether it was on. |
| `send` (Send an email) | changes | Sends one plain-text email to the recipients given, with up to 5 files of 3 MB in all. It comes from the address in the connection's Send email as. |
| `set_out_of_office` (Turn a person's out-of-office reply on or off) | changes | Turns a person's Gmail out-of-office reply on, with a subject, a message and optional first and last days, or off. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `set_shared_drive_role` (Set a role in a shared drive) | changes | Gives a member of a shared drive exactly this role and end date, or takes them out of it. Sends no email. |
| `storage_per_person` (Show how much storage each person uses) | reads | Shows storage per person (total, Drive, Gmail; MB) on a day. Figures come 2-3 days late; if empty with a warning, try an earlier day. Needs the usage scope. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so they can no longer sign in. |
| `transfer_files` (Give a person's files to someone else) | changes | Gives all of one person's Drive files to another, e.g. when they leave. Runs in background; see “Check a file transfer”. Needs the admin.datatransfer scope. |
| `turn_off_forwarding` (Turn off a person's mail forwarding) | changes | Stops Gmail from forwarding a person's new mail automatically to another address. The forwarding address stays in their settings. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_group_settings` (Change who can post to or join a group) | changes | Changes who may post to a group, join it and see its members and posts, and whether outsiders may be members. Only the values given change. |
| `update_room` (Change a room) | changes | Changes a room's name, capacity, building, floor, kind or description. Only the values given change. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_page_token`
- personal: `changed_by`, `creationtime`, `delegate`, `delegates`, `email`, `familyname`, `files`, `forwarding_addresses`, `forwarding`, `from_user`, `fullname`, `givenname`, `group`, `groups`, `lastlogintime`, `members`, `name`, `outside`, `owner`, `owners`, `people`, `primaryemail`, `recipients`, `shared_with`, `shares`, `to_user`, `to`, `user`, `users`, `who`
- identifier: `drive_id`, `file_id`, `group_key`, `id`, `link`, `login`, `member_key`, `org_unit_path`, `org_units`, `orgunitpath`, `permission_id`, `room_id`, `transfer_id`, `user_key`
- text: `description`, `file_name`, `message`, `out_of_office`, `settings`, `subject`, `title`, `warnings`
- organisational: `building_id`, `calendar`, `capacity`, `category`, `changed_at`, `changed`, `copy_needs_writer`, `count`, `created`, `date`, `deleted`, `delivery_settings`, `directmemberscount`, `discoverable`, `domain_only`, `domain`, `drive_mb`, `drive_title`, `drives`, `enabled`, `end`, `expires`, `floor`, `forwarding_on`, `hidden`, `isadmin`, `isdelegatedadmin`, `isenrolledin2sv`, `keep`, `member_count`, `members_only`, `messages_mb`, `more`, `moved`, `must_change`, `on`, `only_domain`, `organisation_only`, `outside_members_allowed`, `previous_expires_at`, `previous_role`, `quota_mb`, `removed`, `requested`, `role`, `room_title`, `room`, `rooms`, `sent`, `start`, `status`, `suspended`, `type`, `used_mb`, `visibility`, `was_group`, `who_can_join`, `who_can_post`, `who_can_view_members`, `who_can_view_posts`
- recommended preset for new connections: `hide-people`

## Tested with

- Google Workspace API Directory v1, Drive v3, Gmail v1, Reports v1, Data Transfer v1, Groups Settings v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
