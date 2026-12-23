# Google Workspace

Manage people, groups, shared files, mail settings and rooms in Google Workspace, from accounts to files shared outside the organisation.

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

Turn on the Drive API, the Gmail API, the Admin SDK API and the Groups Settings API in the service account's Google Cloud project.

"Find files shared outside the organisation" reads Google's Drive audit log, which keeps about six months: it shows the latest sharing change of each file, so check a file's shares now with "Show who can open a file" before changing them. Google fills in a day's storage figures two to three days later.

<!-- generated below: do not edit -->

<a id="google_workspace"></a>

## Reference

Manage people, groups, shared files, mail settings and rooms in Google Workspace, from accounts to files shared outside the organisation.

Key `google_workspace`, declarative module, version 1.15.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. In the Google Cloud console, choose or create a project, then open IAM & Admin → Service Accounts → Create service account.
2. Open the service account, go to Keys → Add key → Create new key → JSON, and save the file. Turn on the Admin SDK API for the project.
3. On the service account, find its client ID (under Show advanced settings, Domain-wide delegation) and note it.
4. Sign in to the Google Admin console as a super administrator. Open Security → Access and data control → API controls → Manage Domain Wide Delegation → Add new. Paste the client ID and the Directory API scopes for users, groups, group members and organisational units.
5. For files, mail settings, rooms and group settings, add these scopes to the same client ID, only those you need: https://www.googleapis.com/auth/drive (files and shared drives), https://www.googleapis.com/auth/admin.reports.audit.readonly (files shared outside), https://www.googleapis.com/auth/admin.reports.usage.readonly (storage), https://www.googleapis.com/auth/admin.datatransfer (giving files to someone), https://www.googleapis.com/auth/gmail.settings.basic and https://www.googleapis.com/auth/gmail.settings.sharing (forwarding, delegates, out-of-office), https://www.googleapis.com/auth/admin.directory.resource.calendar (rooms) and https://www.googleapis.com/auth/apps.groups.settings (group settings). Turn on the Drive, Gmail, Admin SDK and Groups Settings APIs for the project.
6. Choose an administrator account for incentru to act as. It needs the user and group management privileges for the actions you use.
7. Paste the key and the administrator's email address here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `service_account_json` (Service account key) | text | secret | The JSON key file of a service account that has domain-wide delegation. Open the file and paste all of it. |
| `subject` (Administrator to act as) | string |  | The email address of the Google Workspace administrator the service account acts for. |
| `customer_id` (Customer ID) | string |  | The ID of your Google Workspace account. Leave it as my_customer to use the account of the administrator above. |
| `domain` (Domain) | string |  | Limits user and group lists to one domain of the account. Empty means all domains. |
| `base_url` (Directory address) | url | advanced | Only to reach the Google Workspace directory through a proxy or a test server. Leave as it is otherwise. |
| `auth_url` (Token address) | url | advanced | Only for a key that names no token address (token_uri), to get tokens through a proxy or a test server. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_mail_delegate` (Give someone access to a person's mailbox) | changes | Makes delegate able to read, send and delete mail in user's Gmail mailbox. Both must be in the organisation. |
| `add_shared_drive_member` (Add someone to a shared drive) | changes | Adds a person or group to a shared drive with a role: organizer (manager), fileOrganizer (content manager), writer (contributor), commenter or reader. Does not send them an email. |
| `change_file_share` (Change what someone can do with a file) | changes | Changes one share of a Drive file to view, comment or edit. With domain_only, replaces a link that anyone can open with a link that only people in the domain can open, keeping its role. Get the permission_id from list_file_shares. Opens the file as owner. |
| `create_room` (Add a room) | changes | Adds a room people can book in Google Calendar. |
| `create_user` (Create a user) | changes | Creates a user with a name and an optional initial password. |
| `delete_room` (Delete a room) | changes | Deletes a room or other calendar resource. Bookings of it are lost. |
| `delete_user` (Delete a user) | changes | Deletes a user; Google keeps the account recoverable for a limited time. |
| `find_outside_members` (Find group members from outside the organisation) | reads | Lists a group's members whose email address is not in the organisation's domains. |
| `find_shared_files` (Find files shared outside the organisation) | reads | Lists files whose sharing was changed to anyone with the link, public on the web, or people outside the organisation, from Google's Drive audit log (it keeps about six months). Shows the latest such change per file; check a file's current shares with list_file_shares. Needs the admin.reports.audit.readonly scope delegated. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_group_settings` (Show a group's settings) | reads | Shows who may post to a group, who may join it, who can see its members and posts, and whether people outside the organisation may be members. Needs the apps.groups.settings scope delegated. |
| `get_mail_settings` (Show a person's mail forwarding, delegates and out-of-office) | reads | Shows a person's Gmail automatic forwarding, the forwarding addresses they added, who has access to their mailbox (delegates) and their out-of-office reply. Needs the gmail.settings.basic and gmail.settings.sharing scopes delegated. |
| `get_room` (Show a room) | reads | Shows one room or other calendar resource. |
| `get_transfer` (Check a file transfer) | reads | Shows how far a data transfer started by transfer_files has got. |
| `get_user` (Get a user) | reads | Reads one user's full record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group; does nothing if they are already a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_file_shares` (Show who can open a file) | reads | Shows a Drive file's name and owner and everyone it is shared with: people, groups, the whole domain, or anyone with the link. Opens the file as owner. Needs the drive scope delegated. |
| `list_group_members` (List who is in a group) | reads | Lists the members of a group with their role (owner, manager or member). Long lists come in pages: pass next_page_token as page_token to get the next page. |
| `list_groups` (List groups) | reads | Lists the groups of the account or domain, or the groups one user belongs to. |
| `list_org_units` (List organisational units) | reads | Lists the organisational units of the account. |
| `list_rooms` (List rooms and other bookable resources) | reads | Lists the rooms and other calendar resources people can book, with their capacity, building and floor. Needs the admin.directory.resource.calendar scope delegated. |
| `list_shared_drive_members` (List who is in a shared drive) | reads | Lists the members of a shared drive and their roles: organizer (manager), fileOrganizer (content manager), writer, commenter, reader. |
| `list_shared_drives` (List shared drives) | reads | Lists the organisation's shared drives, with their IDs and who may open their files. Needs the drive scope delegated. |
| `list_users` (List users) | reads | Lists the users of the account or domain, optionally narrowed by a search query or an organisational unit. |
| `move_user` (Move a user) | changes | Moves a user to another organisational unit. |
| `remove_file_share` (Stop sharing a file with someone) | changes | Removes one share of a Drive file: a person, a group, the domain, or the link anyone can open. Get the permission_id from list_file_shares. Opens the file as owner. |
| `remove_mail_delegate` (Take away someone's access to a person's mailbox) | changes | Removes a delegate from a person's Gmail mailbox. |
| `remove_shared_drive_member` (Remove someone from a shared drive) | changes | Removes a person or group from a shared drive. They lose access to its files unless they are shared with them another way. |
| `restore_out_of_office` (Put back a person's out-of-office reply) | changes | Puts a person's Gmail out-of-office reply back exactly as get_mail_settings gave it before: its text, days, who gets it and whether it was on. |
| `set_out_of_office` (Turn a person's out-of-office reply on or off) | changes | Turns a person's Gmail out-of-office reply on, with a subject, a message and optional first and last days, or off. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `storage_per_person` (Show how much storage each person uses) | reads | Shows, for each person (or one person), the storage used in all, in Drive and in Gmail, in MB, on a given day. Google fills in a day's figures two to three days later; an empty result with a warning means the day is not ready yet, so try an earlier day. Needs the admin.reports.usage.readonly scope delegated. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so they can no longer sign in. |
| `transfer_files` (Give a person's files to someone else) | changes | Moves the ownership of every Drive file one person owns to another person, through Google's data transfer (as when someone leaves). Google does the transfer in the background; follow it with get_transfer. Needs the admin.datatransfer scope delegated. |
| `turn_off_forwarding` (Turn off a person's mail forwarding) | changes | Stops Gmail from forwarding a person's new mail automatically to another address. The forwarding address stays in their settings. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_group_settings` (Change who can post to or join a group) | changes | Changes who may post to a group, who may join it, who can see its members and posts, and whether people outside the organisation may be members. Only the values given change. |
| `update_room` (Change a room) | changes | Changes a room's name, capacity, building, floor, kind or description. Only the values given change. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_page_token`
- personal: `changed_by`, `creationtime`, `delegate`, `delegates`, `email`, `familyname`, `files`, `forwarding_addresses`, `forwarding`, `from_user`, `fullname`, `givenname`, `group`, `groups`, `lastlogintime`, `members`, `name`, `outside`, `owner`, `owners`, `people`, `primaryemail`, `shared_with`, `shares`, `to_user`, `to`, `user`, `users`, `who`
- identifier: `drive_id`, `file_id`, `group_key`, `id`, `link`, `member_key`, `org_unit_path`, `org_units`, `orgunitpath`, `permission_id`, `room_id`, `transfer_id`, `user_key`
- text: `description`, `file_name`, `message`, `out_of_office`, `settings`, `subject`, `title`, `warnings`
- organisational: `building_id`, `calendar`, `capacity`, `category`, `changed_at`, `changed`, `copy_needs_writer`, `count`, `created`, `date`, `deleted`, `directmemberscount`, `discoverable`, `domain_only`, `domain`, `drive_mb`, `drive_title`, `drives`, `enabled`, `end`, `expires`, `floor`, `forwarding_on`, `hidden`, `isadmin`, `isenrolledin2sv`, `keep`, `member_count`, `members_only`, `messages_mb`, `more`, `moved`, `on`, `only_domain`, `organisation_only`, `outside_members_allowed`, `quota_mb`, `removed`, `requested`, `role`, `room_title`, `room`, `rooms`, `start`, `status`, `suspended`, `type`, `used_mb`, `visibility`, `who_can_join`, `who_can_post`, `who_can_view_members`, `who_can_view_posts`
- recommended preset for new connections: `hide-people`

## Tested with

- Google Workspace API Directory v1, Drive v3, Gmail v1, Reports v1, Data Transfer v1, Groups Settings v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
