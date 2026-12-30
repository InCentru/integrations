# Google Workspace

Manage people, account security, groups, shared files, mail settings and rooms in Google Workspace.

## Setup

A script does most of the setup. You run it yourself in Google Cloud Shell; the setup steps below give the line to paste. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Google's commands. It has not been run against a real organisation.

## Scopes

The service account acts through domain-wide delegation. People, groups and organisational units need the four Directory API scopes in the setup steps. Each other part needs its own scope, added to the same client ID under Security → Access and data control → API controls → Manage Domain Wide Delegation in the Google Admin console. Add only the ones you use: an action whose scope is missing fails on its own and the rest keep working.

| For | Scope | Actions act as |
|---|---|---|
| Files and shared drives | `https://www.googleapis.com/auth/drive` | the file's owner, or the administrator for shared drives |
| Signing people out, app passwords, connected apps, 2-step verification | `https://www.googleapis.com/auth/admin.directory.user.security` | the administrator |
| Files shared outside the organisation, and sign-ins | `https://www.googleapis.com/auth/admin.reports.audit.readonly` | the administrator |
| Storage per person | `https://www.googleapis.com/auth/admin.reports.usage.readonly` | the administrator |
| Giving a person's files to someone else | `https://www.googleapis.com/auth/admin.datatransfer` | the administrator |
| Mail forwarding, delegates, out-of-office, filters, IMAP and POP, and send-as addresses | `https://www.googleapis.com/auth/gmail.settings.basic` and `https://www.googleapis.com/auth/gmail.settings.sharing` | the person whose mailbox it is |
| Rooms and other bookable resources | `https://www.googleapis.com/auth/admin.directory.resource.calendar` | the administrator |
| Group settings | `https://www.googleapis.com/auth/apps.groups.settings` | the administrator |
| Finding and binning messages | `https://www.googleapis.com/auth/gmail.modify` | the person whose mailbox it is |
| Sending email | `https://www.googleapis.com/auth/gmail.send` | the address in **Send email as** |

To let incentru only look, allow the four Directory API scopes and the one for rooms with `.readonly` at the end, such as `https://www.googleapis.com/auth/admin.directory.user.readonly`, together with the two `admin.reports` ones. Files and shared drives can be looked at with `https://www.googleapis.com/auth/drive.readonly`. The other parts need their scope as it is in the table, also for only looking.

If you allow fewer scopes than the setup steps list, put the same list in **Allowed scopes**. incentru then asks Google for the `.readonly` form where that is the one you allowed. Leave the field empty when you allowed all of them, with or without the ones for sending email and for messages.

The connection check asks Google for each scope and names the ones that are missing. After you change the scopes in the Google Admin console, give Google a few minutes before you check again. A scope you took out can still show as allowed for up to an hour.

Turn on the Drive API, the Gmail API, the Admin SDK API and the Groups Settings API in the service account's Google Cloud project.

"Find files shared outside the organisation" reads Google's Drive audit log, which keeps about six months: it shows the latest sharing change of each file, so check a file's shares now with "Show who can open a file" before changing them. Google fills in a day's storage figures two to three days later.

## Account security

- **An administrator's own sign-in security can be changed only by a super administrator.** If the administrator to act as is not one, Google refuses these changes for people who hold an administrator role.
- Signing someone out ends their sessions in browsers and on devices. Gmail can take up to an hour. Connected apps and app passwords are separate ways in: remove them too. Set a new password as well, or whoever knows the old one signs in again.
- Signing out, and removing app passwords and connected apps, can't be undone, so each of these always waits for a person's approval. The person makes a new app password or lets the app in again.
- incentru never shows backup codes, only how many are left. After making new ones, read them in the Google Admin console, on the person's page under Security.
- 2-step verification can't be turned off while the organisation requires it for that person. Make new backup codes instead. Google also refuses it for people in its Advanced Protection Program.
- Google's log of sign-ins keeps about six months, and the latest ones can take a while to show. The country comes from the IP address, so a VPN can hide where someone is.

These actions follow Google's documentation and have not been tried on a real Google Workspace.

## Lock out whoever took over an account

This task does the whole list for one account after one approval. It is on the person's page and in **Find**, and an AI tool can run it.

1. It shows what is there: 2-step verification, the sign-ins of the last 7 days, app passwords, connected apps, and the mail settings.
2. It sets a new password, which is shown once in the app and never to an AI tool. Google asks the person for a new one when they next sign in.
3. It signs them out everywhere, removes their app passwords and connected apps, and replaces their backup codes when 2-step verification is on.
4. It turns off mail forwarding, IMAP and POP. It removes the people who can read the mailbox, filters that hide or forward mail, and send-as addresses of another domain.

- You can leave out any step but the password and the sign-out. Turning off 2-step verification is left out unless you turn it on. Do that only when a stranger set it up and the person can't sign in.
- The task does not suspend the account. To block it while you look, use `suspend_user` first.
- Undoing the task brings back the filters, IMAP and POP, the send-as addresses and the people who can read the mailbox. The rest can't be undone.
- When something can't be read, the steps that depend on it fail and the task ends as failed. The other steps still run.
- It shows where replies go when the person's own address has another reply address, but doesn't change it: the person does that in Gmail's settings.
- It does not check the recovery email address and phone, which can also let a stranger back in. Look at them in the Google Admin console, and at the sign-ins, which show when they were changed.
- A mailbox rule or an app can be there for a good reason. Tell the person what was removed.

To take out messages sent from the account, use the task "Take a message out of mailboxes" ([Find and bin messages](#find-and-bin-messages)).

This follows Google's documentation and has not been tried on a real Google Workspace.

## Mail settings

Whoever took over an account often leaves something behind in its mailbox: a filter that hides warnings or forwards invoices, or an address to send from. "Show a person's mail settings" lists all of it in one place.

- A filter counts as hiding mail when it forwards it, puts it in the bin or in spam, skips the inbox, or marks it as read. Many people have such filters for good reasons, so read what a filter does before you remove it.
- A removed filter can be put back and gets a new ID. One that forwards mail can come back only while its address is still among the mailbox's forwarding addresses.
- Turning off IMAP and POP stops mail programs that read the mailbox that way. The person can turn them on again in Gmail's settings, unless the organisation doesn't allow it.
- A removed send-as address can be put back. An address outside the organisation has to be confirmed again by its owner, from an email Google sends. One that sends through its own mail server has to be added again in Gmail, because Google doesn't give out its password.
- "Other domain" marks a send-as address whose domain differs from the person's own address. If your organisation has several domains, it can be one of yours.

The actions for filters, IMAP and POP, and send-as addresses follow Google's documentation and have not been tried on a real Google Workspace.

## Find and bin messages

Use this for a message that should not have arrived, such as one sent from an account that somebody else took over. It needs the scope `https://www.googleapis.com/auth/gmail.modify`. It is off unless you allow it: the setup script asks, and the scope is not in the line of the setup steps.

- **Google has no smaller scope for this and can't limit it to some mailboxes.** Whoever has the service account key can then read, change and send mail as anyone in the organisation. If that is too much, use the investigation tool in the Google Admin console, where your edition has it.
- You search one mailbox at a time by sender, subject and time. incentru counts the messages and shows the sender, subject and time of the newest 10. It never asks Google for their text.
- The words of the subject have to stand next to each other. Gmail looks for whole words, not parts of them.
- A search finds at most 1,000 messages and says when there are more. It leaves out the bin and spam.
- Messages go to the bin and can be put back until Google empties it after 30 days. Those that were in the inbox go back there.
- A day without a time means the start of that day. To search one whole day, give the next day as the end.
- The connection check looks for this scope only when **Allowed scopes** names it.

This follows Google's documentation and has not been tried on a real Google Workspace.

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

Manage people, account security, groups, shared files, mail settings and rooms in Google Workspace.

Key `google_workspace`, declarative module, version 1.27.0, published by incentru. Capabilities: test, discover, search.

**Setup**

1. The quickest way is a script that you run yourself in Google Cloud Shell, as a super administrator. It asks what incentru may do, makes the service account and its key, and shows what to allow in the Admin console. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.cloud.google.com and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/c2419d2821cb13d52782fff37d63edcf38d813df/setup/google_workspace.sh -o incentru.sh && bash incentru.sh
3. Copy the whole block the script ends with and paste it into the Service account key field: the app fills in the other fields. If yours doesn't, copy the value of each line into its field: service_account_json is the Service account key, subject the Administrator to act as, scopes the Allowed scopes, and mail_from, if you chose to send email, Send email as.
4. Without the script: choose or create a project in the Google Cloud console and turn on the four APIs incentru uses at once: https://console.cloud.google.com/flows/enableapi?apiid=admin.googleapis.com,drive.googleapis.com,gmail.googleapis.com,groupssettings.googleapis.com
5. Open the page with the link by the Service account key field and click Create service account. Open the account, choose Keys → Add key → Create new key → JSON and save the file. If Google says that making keys is not allowed, an organisation administrator has to lift the policy iam.disableServiceAccountKeyCreation for this project.
6. As a super administrator, open the page with the link by the Administrator to act as field and click Add new. The client ID is the number after client_id in the JSON file. Paste this as the scopes: https://www.googleapis.com/auth/admin.directory.user,https://www.googleapis.com/auth/admin.directory.group,https://www.googleapis.com/auth/admin.directory.group.member,https://www.googleapis.com/auth/admin.directory.orgunit,https://www.googleapis.com/auth/drive,https://www.googleapis.com/auth/admin.reports.audit.readonly,https://www.googleapis.com/auth/admin.reports.usage.readonly,https://www.googleapis.com/auth/admin.datatransfer,https://www.googleapis.com/auth/gmail.settings.basic,https://www.googleapis.com/auth/gmail.settings.sharing,https://www.googleapis.com/auth/admin.directory.resource.calendar,https://www.googleapis.com/auth/apps.groups.settings,https://www.googleapis.com/auth/admin.directory.user.security
7. You can allow less. The first four scopes are people, groups, their members and organisational units, which incentru always needs; with .readonly after each of them it can only look. The others are files and shared drives, files shared outside and sign-ins, storage, giving files to someone, mail settings (two), rooms, group settings, and signing people out with their app passwords, connected apps and 2-step verification. If you allow less than the whole line, put the same list in Allowed scopes.
8. Only if incentru should send email, such as reports and alerts: add https://www.googleapis.com/auth/gmail.send to the scopes too, and fill in Send email as with the address of the mailbox it comes from. Google can't limit this to one mailbox: whoever has the key can send as anyone in your organisation. What else you can do: https://github.com/InCentru/integrations/blob/main/setup/README.md#send-email
9. Only if incentru should find messages in people's mailboxes and move them to the bin: add https://www.googleapis.com/auth/gmail.modify to the scopes too. Google has no smaller scope for it and can't limit it to some mailboxes: whoever has the key can read, change and send mail as anyone in your organisation. If Allowed scopes is filled in, add it there too. What to know first: https://github.com/InCentru/integrations/blob/main/setup/README.md#find-and-bin-messages
10. Choose an administrator account for incentru to act as. It needs the user and group management privileges for the actions you use.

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
| `add_mail_filter` (Put back a mail filter) | changes | Adds a filter to a Gmail mailbox as list_mail_filters or remove_mail_filter gave it. It gets a new ID. |
| `add_send_as` (Let a person send mail as another address) | changes | Adds an address a person can send mail as from Gmail. Google asks the owner of an address outside the organisation to confirm it by email. |
| `add_shared_drive_member` (Add someone to a shared drive) | changes | Adds a person or group to a shared drive with a role, or changes the role of someone already in it. Sends no email. |
| `bin_messages` (Move messages to the bin) | changes | Moves the messages of a mailbox that match the sender, subject and time to the bin, at most 1,000 at once. They can be put back until Google empties the bin after 30 days. Needs the scope gmail.modify. |
| `change_file_share` (Change what someone can do with a file) | changes | Changes one share of a Drive file to view, comment or edit. With “Organisation only”, a link anyone can open becomes a domain-only one with the same role. |
| `create_room` (Add a room) | changes | Adds a room people can book in Google Calendar. |
| `create_user` (Create a user) | changes | Creates a user with a name and an optional initial password. |
| `delete_room` (Delete a room) | changes | Deletes a room or other calendar resource. Bookings of it are lost. |
| `delete_user` (Delete a user) | changes | Deletes a user; Google keeps the account recoverable for a limited time. |
| `find_messages` (Find a message in a mailbox) | reads | Counts the messages of a mailbox by sender, subject and time, and shows the sender, subject and time of the newest 10, never their text. Leaves out the bin and spam. Needs the scope gmail.modify. |
| `find_outside_members` (Find group members from outside the organisation) | reads | Lists a group's members whose email address is not in the organisation's domains. |
| `find_shared_files` (Find files shared outside the organisation) | reads | Finds files shared by link, publicly or outside, in about six months of Drive's audit log: each file's latest change, not current shares. Needs the audit scope. |
| `get_group` (Get a group) | reads | Reads one group's record. |
| `get_group_settings` (Show a group's settings) | reads | Shows who may post to a group, join it and see its members and posts, and whether outsiders may be members. |
| `get_mail_settings` (Show a person's mail settings) | reads | Shows a person's mail forwarding, delegates, out-of-office reply, filters, IMAP and POP, and send-as addresses. Needs the Gmail settings scopes. |
| `get_room` (Show a room) | reads | Shows one room or other calendar resource. |
| `get_transfer` (Check a file transfer) | reads | Shows how far a file transfer has got. |
| `get_two_step` (Check a person's 2-step verification) | reads | Shows whether 2-step verification is on, whether the organisation requires it, and how many backup codes are left, never the codes. |
| `get_user` (Get a user) | reads | Reads one user's full record. |
| `group_add_member` (Add a group member) | changes | Adds a user to a group; does nothing if they are already a member. |
| `group_remove_member` (Remove a group member) | changes | Removes a user from a group; does nothing if they are not a member. |
| `list_app_passwords` (List a person's app passwords) | reads | Lists the app passwords a person made: name, when each was made and last used. They let a mail program in without 2-step verification. |
| `list_connected_apps` (List the apps connected to an account) | reads | Lists the apps a person let into their Google account: name, what each may do (scopes), and whether Google knows the app's maker. |
| `list_file_shares` (Show who can open a file) | reads | Shows a Drive file's name and owner and everyone it is shared with: people, groups, the whole domain, or anyone with the link. |
| `list_group_members` (List who is in a group) | reads | Lists a group's members and their role (owner, manager or member). Long lists come in pages. |
| `list_groups` (List groups) | reads | Lists the groups of the account or domain, or the groups one user belongs to. |
| `list_mail_filters` (List a person's mail filters) | reads | Lists the filters of a Gmail mailbox: which mail each one looks for, what it does with it, and whether it hides mail from the inbox or forwards it. |
| `list_org_units` (List organisational units) | reads | Lists the organisational units of the account. |
| `list_rooms` (List rooms and other bookable resources) | reads | Lists the rooms and other calendar resources people can book, with their capacity, building and floor. |
| `list_send_as` (List a person's send-as addresses) | reads | Lists the addresses a person can send mail as from Gmail, and which of them belong to another domain than their own address. |
| `list_shared_drive_members` (List who is in a shared drive) | reads | Lists the members of a shared drive and their roles: organizer (manager), fileOrganizer (content manager), writer, commenter, reader. |
| `list_shared_drives` (List shared drives) | reads | Lists the organisation's shared drives, with their IDs and who may open their files. Needs the drive scope. |
| `list_sign_ins` (Show a person's sign-ins) | reads | Lists sign-ins, failed ones and security changes from Google's log, newest first: when, IP address, country, how. 7 days by default; the log keeps six months. |
| `list_users` (List users) | reads | Lists the users of the account or domain, optionally narrowed by a search query or an organisational unit. |
| `move_user` (Move a user) | changes | Moves a user to another organisational unit. |
| `new_backup_codes` (Make new backup codes) | changes | Makes ten new backup codes for 2-step verification; the old ones stop working. An administrator reads them in the Admin console: the person's page, Security. |
| `remove_app_password` (Remove an app password) | changes | Removes one app password of a person, so the program that uses it can no longer sign in. |
| `remove_connected_app` (Take away an app’s access) | changes | Takes away the access a person gave an app to their Google account. The person can let the app in again. |
| `remove_file_share` (Stop sharing a file with someone) | changes | Removes one share of a Drive file: a person, a group, the domain, or the link anyone can open. |
| `remove_mail_delegate` (Take away someone's access to a person's mailbox) | changes | Removes a delegate from a person's Gmail mailbox. |
| `remove_mail_filter` (Remove a person's mail filter) | changes | Removes one filter of a Gmail mailbox. Mail it already moved, forwarded or labelled stays as it is. |
| `remove_send_as` (Remove a person's send-as address) | changes | Removes an address a person can send mail as from Gmail. Their own address always stays. |
| `remove_shared_drive_member` (Remove someone from a shared drive) | changes | Removes a person or group from a shared drive. They lose access to its files unless they are shared with them another way. |
| `restore_imap_pop` (Put back a person's IMAP and POP settings) | changes | Puts the IMAP and POP settings of a Gmail mailbox back as they were. |
| `restore_messages` (Take messages out of the bin) | changes | Takes messages out of a mailbox's bin, and puts those that were in the inbox back there. Needs the scope gmail.modify. |
| `restore_out_of_office` (Put back a person's out-of-office reply) | changes | Puts a person's out-of-office reply back as it was: its text, days, who gets it and whether it was on. |
| `send` (Send an email) | changes | Sends one plain-text email to the recipients given, with up to 5 files of 3 MB in all. It comes from the address in the connection's Send email as. |
| `set_out_of_office` (Turn a person's out-of-office reply on or off) | changes | Turns a person's Gmail out-of-office reply on, with a subject, a message and optional first and last days, or off. |
| `set_password` (Set a password) | changes | Sets a new password for a user. |
| `set_shared_drive_role` (Set a role in a shared drive) | changes | Gives a member of a shared drive exactly this role and end date, or takes them out of it. Sends no email. |
| `sign_out_everywhere` (Sign someone out everywhere) | changes | Ends all of a person's Google sessions, on the web and on devices. Gmail can take an hour; connected apps and app passwords keep working until removed. |
| `storage_per_person` (Show how much storage each person uses) | reads | Shows storage per person (total, Drive, Gmail; MB) on a day. Figures come 2-3 days late; if empty with a warning, try an earlier day. Needs the usage scope. |
| `suspend_user` (Suspend a user) | changes | Suspends a user so they can no longer sign in. |
| `transfer_files` (Give a person's files to someone else) | changes | Gives all of one person's Drive files to another, e.g. when they leave. Runs in background; see “Check a file transfer”. Needs the admin.datatransfer scope. |
| `turn_off_forwarding` (Turn off a person's mail forwarding) | changes | Stops Gmail from forwarding a person's new mail automatically to another address. The forwarding address stays in their settings. |
| `turn_off_imap_pop` (Turn off IMAP and POP for a person) | changes | Stops mail programs from reading a Gmail mailbox over IMAP or POP. Gmail on the web and in Google's own apps keeps working. |
| `turn_off_two_step` (Turn off 2-step verification) | changes | Turns off a person's 2-step verification and removes their second steps, so they can set it up again. Not possible while the organisation requires it. |
| `unsuspend_user` (Unsuspend a user) | changes | Lets a suspended user sign in again. |
| `update_group_settings` (Change who can post to or join a group) | changes | Changes who may post to a group, join it and see its members and posts, and whether outsiders may be members. Only the values given change. |
| `update_room` (Change a room) | changes | Changes a room's name, capacity, building, floor, kind or description. Only the values given change. |
| `update_user` (Update a user) | changes | Changes fields of a user. |

**Privacy defaults** on this connector's connections

- credential: `next_page_token`
- personal: `changed_by`, `country`, `creationtime`, `delegate`, `delegates`, `email`, `familyname`, `files`, `forward_to`, `forwarding_addresses`, `forwarding`, `from_user`, `from`, `fullname`, `givenname`, `group`, `groups`, `ip`, `lastlogintime`, `members`, `name`, `outside`, `owner`, `owners`, `people`, `primaryemail`, `recipients`, `reply_to`, `send_as`, `sender`, `shared_with`, `shares`, `sign_ins`, `to_user`, `to`, `user`, `users`, `who`
- identifier: `client_id`, `code_id`, `drive_id`, `file_id`, `filter_id`, `group_key`, `id`, `inbox_ids`, `link`, `login`, `member_key`, `message_id`, `message_ids`, `org_unit_path`, `org_units`, `orgunitpath`, `permission_id`, `room_id`, `transfer_id`, `user_key`
- text: `app`, `apps`, `description`, `file_name`, `filter`, `filters`, `imap_settings`, `message`, `messages`, `out_of_office`, `pop_settings`, `program`, `programs`, `settings`, `signature`, `subject`, `title`, `warnings`, `words`
- organisational: `backup_codes_left`, `building_id`, `calendar`, `capacity`, `category`, `changed_at`, `changed`, `copy_needs_writer`, `count`, `created`, `date`, `default`, `deleted`, `delivery_settings`, `directmemberscount`, `discoverable`, `does`, `domain_only`, `domain`, `drive_mb`, `drive_title`, `drives`, `enabled`, `end`, `enforced`, `expires`, `failed_count`, `failed`, `floor`, `forwarding_on`, `hidden`, `hiding_count`, `hiding`, `imap_on`, `imap`, `in_inbox`, `installed`, `isadmin`, `isdelegatedadmin`, `isenrolledin2sv`, `keep`, `last_used`, `made`, `member_count`, `members_only`, `messages_mb`, `method`, `more`, `moved`, `must_change`, `on`, `only_domain`, `organisation_only`, `other_domain`, `outside_members_allowed`, `pop_on`, `pop`, `previous_expires_at`, `previous_role`, `primary`, `quota_mb`, `removed`, `requested`, `role`, `room_title`, `room`, `rooms`, `scopes`, `sent`, `signed_out`, `since`, `start`, `status`, `suspended`, `suspicious_count`, `suspicious`, `time`, `treat_as_alias`, `type`, `unregistered`, `until`, `used_mb`, `visibility`, `was_group`, `what`, `who_can_join`, `who_can_post`, `who_can_view_members`, `who_can_view_posts`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Google Workspace API Directory v1 with its security parts (sign out, app passwords, tokens, backup codes, 2-step verification), Drive v3, Gmail v1 with its settings (forwarding, delegates, filters, IMAP, POP, send-as) and messages, Reports v1 with the drive and login logs, Data Transfer v1, Groups Settings v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
