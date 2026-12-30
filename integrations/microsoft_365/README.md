# Microsoft 365

See and change mail rules and out-of-office replies, trace messages, find files shared outside, see mailbox and OneDrive use, and manage teams, the people in them, channels and devices in Microsoft 365.

This integration is separate from Entra ID, so a connection that only manages people and groups does not need consent for mail, files, sites and devices. Both can use the same app registration.

## Setup

A script does most of the setup. You run it yourself in Azure Cloud Shell, which needs an Azure subscription; the setup steps below give the line to paste. One run covers both Microsoft 365 and Entra ID. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Microsoft's commands. It has not been run against a real organisation.

## Permissions

The app signs in with its own Microsoft Graph application permissions, granted with admin consent. Add only the ones for the parts you use: an action whose permission is missing fails on its own and the rest keep working. The connection test shows which parts are allowed.

| For | To look | To change |
|---|---|---|
| People | `User.Read.All` | |
| Mail rules, forwarding and out-of-office replies | `MailboxSettings.Read` | `MailboxSettings.ReadWrite` |
| Message trace | `ExchangeMessageTrace.Read.All`, and [Microsoft's app for it](#trace-messages) | |
| Mailbox, shared mailbox and OneDrive usage | `Reports.Read.All` | |
| Who can open files | `Files.ReadWrite.All` | `Files.ReadWrite.All` |
| SharePoint sites | `Sites.Read.All` | |
| Teams, and archiving them | `GroupMember.Read.All` and `Directory.Read.All` | `TeamSettings.ReadWrite.All` |
| Team members and owners | `TeamMember.Read.All` | `TeamMember.ReadWrite.All` |
| Creating a team | | `Team.Create` |
| Channels | `Channel.ReadBasic.All` | `ChannelSettings.ReadWrite.All` |
| Managed devices (needs Intune) | `DeviceManagementManagedDevices.Read.All` | |
| Sending email | | none when limited to one mailbox in Exchange, otherwise `Mail.Send` |

A permission to change something also allows looking at it. Teams can be listed with `GroupMember.Read.All` alone; `Directory.Read.All` lets incentru look up the name of one team. Creating a team, and adding or removing many people at once, also look people up, with `User.Read.All`.

## Mail rules

- An inbox rule shows what it looks for and what it does, in words. A rule that moves mail shows the name of the folder only when the app also has `Mail.ReadBasic.All`; without it, it says "another folder". The setup script doesn't ask for that permission, because it lets the app see who writes to whom in every mailbox.
- Deleting a rule can be undone: incentru makes the rule again, and it gets a new code. A rule that Exchange shows with an error can't be made again, so look at what it does first. To only stop a rule, turn it off.
- A rule made by an app, which Microsoft marks as read-only, can't be changed here.

## Trace messages

- Microsoft keeps the trace of a message for 90 days and shows at most 10 days at once. Without dates, the last 48 hours are shown.
- The trace is answered by an app of Microsoft's that has to be in your directory. The setup script adds it when you choose mail settings. By hand, run this once in Azure Cloud Shell: `az ad sp create --id 8bd644d1-64a1-4d4b-ae52-2e0cbf64e373`. It can take a few hours to work.
- It is available in the public cloud only.

## Files shared outside

- incentru looks at one library at a time, folders included. In one go it checks up to 1,000 shared files and folders and walks up to 50 pages of the library. When there is more, the answer has a next part to ask for.
- These count as outside: links that anyone can open, guests, and people whose address is in another domain. The domains of your organisation are read from Microsoft when the app may read them, for example with `Directory.Read.All`. Otherwise give them in **Our domains**; without them only links for anyone and guests are found.
- Access that comes from a folder is listed once, at that folder.
- Microsoft promises to mark every shared file only for apps with `Sites.FullControl.All`, so a shared file can be missing from the list. The setup script doesn't ask for that permission, because it gives control over every site.
- To stop a share, use "Stop a file being shared by link" with the codes from the list.

## People in a team

- Up to 1,000 people can be added to a team or taken out in one go. If one of the accounts doesn't exist, nobody is added. When Microsoft refuses some people, for example because they have no Teams licence, the answer names them and says why.
- A team can't lose its last owner.
- A new team is made in the background and can take some minutes to show. Undo doesn't delete it: archive the team, or delete it in the Teams admin center.

## Send email

Fill in **Send email as** and allow sending, and reports, alerts and AI tools can send email through this connection. It is off unless you do both. There are two ways to allow it:

- **From one mailbox only, which is the better one.** An Exchange Administrator allows it in Exchange, through [RBAC for Applications](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac). The setup script shows the commands filled in, and [setup/README.md](../../setup/README.md#send-email) has them too. A change takes 30 minutes to 2 hours to work.
- **From every mailbox.** The application permission `Mail.Send`, with admin consent, lets the app send email as anyone in your organisation. It doesn't let it read any. The connection test then says "Can send email, as anyone in the organisation".

**Use only one of them, because the two add up.** While `Mail.Send` is accepted in Entra, a limit set in Exchange does nothing. A limit set in Exchange may not show in the connection test, so send yourself a test message.

- incentru always sends as the address in **Send email as**. Give the user name (user principal name) of an account with a mailbox: that is the only address Microsoft documents here. Sent email is in the Sent Items of that mailbox.
- One email carries plain text of up to 200,000 characters and up to 5 files, 3 MB in all.
- Microsoft accepts an email first and delivers it later. When an address doesn't exist, the answer about it arrives in the mailbox it was sent from.

## What it does not see

- Mailbox and OneDrive usage come from Microsoft's usage reports, read through the Microsoft Graph beta reports endpoint. Microsoft fills them a day or two late. They show codes instead of names until "Display concealed user, group, and site names in all reports" is turned off in the Microsoft 365 admin center → Settings → Org settings → Reports.
- Forwarding set on a whole mailbox by an administrator in Exchange. Check it in the Exchange admin center.
- Who may open somebody else's mailbox or a shared one (Full Access), or send as it (Send As). Microsoft gives this to Exchange PowerShell and the Exchange admin center only. Who may send on behalf of a mailbox and who may open single folders isn't shown either.
- "Find files shared by link" looks one folder level deep: the top of a OneDrive or document library, or the folder you name. "Find files shared outside" looks at the whole library.
- Channels are read once a day, because Microsoft gives them one team at a time. A new channel can be picked after the next daily read, or after you refresh the list. Until then, and without `Channel.ReadBasic.All`, type the channel's code.

<!-- generated below: do not edit -->

<a id="microsoft_365"></a>

## Reference

See mail rules, trace messages, find files shared outside, and manage teams, out-of-office replies and more in Microsoft 365.

Key `microsoft_365`, declarative module, version 1.18.0, published by incentru. Capabilities: test.

**Setup**

1. The quickest way is a script that you run yourself in Azure Cloud Shell, which needs an Azure subscription. It asks what incentru may do, makes the app registration and its client secret, and shows the page where the permissions are accepted. Accepting them takes a Global Administrator or a Privileged Role Administrator. One run also covers Entra ID, with the same app. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.azure.com, choose Bash and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/53b65802fcf029d0a3c307645bb8605859e14457/setup/microsoft.sh -o incentru.sh && bash incentru.sh
3. Copy the whole block the script ends with and paste it into the Client secret field: the app fills in the other fields. If yours doesn't, copy the value of each line into its field: tenant_id is the Directory (tenant) ID, client_id the Application (client) ID, client_secret the Client secret, and mail_from, if you chose to send email, Send email as.
4. Without the script, or without an Azure subscription: open the page with the link by the Application (client) ID field as an administrator who can register applications. Click New registration, type incentru as the name and click Register. Copy the Application (client) ID and the Directory (tenant) ID.
5. Open Certificates & secrets → Client secrets → New client secret, click Add and copy the Value.
6. Open API permissions → Add a permission → Microsoft Graph → Application permissions and add those for the parts you want. People: User.Read.All. Mail rules and out-of-office: MailboxSettings.Read to look, MailboxSettings.ReadWrite to change. Message trace: ExchangeMessageTrace.Read.All. Mailbox and OneDrive use: Reports.Read.All. Shared files: Files.ReadWrite.All. SharePoint sites: Sites.Read.All. Teams: GroupMember.Read.All and Directory.Read.All (the teams and their names), TeamMember.Read.All to see members or TeamMember.ReadWrite.All to change them, Team.Create to create teams, TeamSettings.ReadWrite.All (archiving), Channel.ReadBasic.All to list channels and ChannelSettings.ReadWrite.All to change them. Devices: DeviceManagementManagedDevices.Read.All. Message trace also needs Microsoft's own app for it in your directory, once: in Azure Cloud Shell run az ad sp create --id 8bd644d1-64a1-4d4b-ae52-2e0cbf64e373. It can take a few hours to work.
7. Click Grant admin consent for your organisation.
8. Only if incentru should send email, such as reports and alerts: fill in Send email as with the mailbox it comes from. Then allow the app to send from that mailbox alone, in Exchange, with a few commands. The other way is the application permission Mail.Send, with admin consent, but it lets the app send as anyone in your organisation. Don't do both, because the two add up. The commands: https://github.com/InCentru/integrations/blob/main/setup/README.md#send-email
9. To see people's names in the mailbox and OneDrive reports, open the Microsoft 365 admin center → Settings → Org settings → Reports and turn off "Display concealed user, group, and site names in all reports".

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `tenant_id` (Directory (tenant) ID) | string |  | The ID of your Microsoft Entra directory. It is shown on the overview page of the app you registered. |
| `client_id` (Application (client) ID) | string |  | The ID of the app you registered for incentru to sign in as. |
| `client_secret` (Client secret) | string | secret | A secret made for that app. Copy its Value, not its Secret ID. The value is shown only once, and the secret expires on the date you chose. |
| `mail_from` (Send email as) | string |  | Only if incentru should send email, such as reports and alerts: the address of the mailbox it comes from, which is also the user name of that account. The setup steps say how to allow it. |
| `authority_host` (Sign-in address) | url | advanced | Only for a national or sovereign cloud. Leave as it is for the public cloud. |
| `graph_base` (Microsoft Graph address) | url | advanced | Only for a national or sovereign cloud. Leave as it is for the public cloud. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `leaving_reply` (Automatic reply for people who left) | string | advanced | What "Someone is leaving" sets as their automatic reply. {name} is the person who left, {new_name} and {new_email} are who takes over. Without {new_name} and {new_email} it is also set when nobody takes over. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_team_owner` (Make someone an owner of a team) | changes | Makes a person an owner of a team. A member becomes an owner; a person not in the team is added as an owner. |
| `add_team_people` (Add people to a team) | changes | Adds up to 1000 people to a team in one go, as members or as owners. Who is already in keeps their role. If an account does not exist, nobody is added. |
| `archive_team` (Archive a team) | changes | Archives a team: channels become read-only, but its SharePoint site stays open to changes. Nothing is deleted; "Bring back an archived team" undoes it. |
| `compare_team_people` (Compare people with a team) | reads | Says which of the people given are in a team already, which are not, and which have no account. Changes nothing. |
| `create_team` (Create a team) | changes | Makes a team in Microsoft Teams, with one owner. Microsoft finishes it in the background, so it can take some minutes to show; add the people after that. A name that a group already has is refused. |
| `find_forwarding` (Find mail forwarded outside the organisation) | reads | Finds inbox rules in everyone's mailboxes that forward mail, marking outside addresses; people without a mailbox are skipped. Admin-set forwarding isn't shown. |
| `find_shared_outside` (Find files shared outside) | reads | Walks a whole SharePoint library or OneDrive, folders included, and lists what is open to people outside: links anyone can open, guests, and addresses of other domains. A site with several libraries lists them first; ask again with one of them. A big library comes in parts. |
| `get_out_of_office` (Show a person's out-of-office reply) | reads | Reads a person's automatic replies: off, on, or on between two times, with the messages for people inside and outside the organisation. |
| `get_team_member` (See someone's role in a team) | reads | Says whether a person is in a team and as what: owner, member or guest. |
| `list_all_channels` (List the channels of all teams) | reads | Lists the channels of every team with their team, 50 teams at a time by default, at most 100, one request each. For one team, list_channels is quicker. |
| `list_channels` (List a team's channels) | reads | Lists the channels of a team with their description and kind (standard, private or shared), and says whether the team is archived. |
| `list_devices` (List managed devices) | reads | Lists devices managed by Intune: owner, system, compliance and last check-in. Can be limited to one person or to one compliance state. |
| `list_forwarding_rules` (List a person's mail forwarding rules) | reads | Lists one mailbox's inbox rules that forward or redirect mail, with the target addresses. Admin-set forwarding in Exchange is not visible. |
| `list_mail_rules` (List a person's inbox rules) | reads | Lists every inbox rule of a mailbox, on or off, with what it looks for and what it does, in words. Rules that hide, delete or forward mail show here. Forwarding set by an administrator doesn't. |
| `list_shared_mailboxes` (List shared mailboxes) | reads | Lists shared mailboxes, space and last use (Graph beta usage report); not who has access. Names show as codes unless the admin center reveals them. |
| `list_sharing_links` (Find files shared by link) | reads | Lists links anyone or the organisation can open in a OneDrive or SharePoint library, one folder level (the top or folder), or for one file. |
| `list_sites` (List SharePoint sites) | reads | Lists SharePoint sites, optionally those whose name matches a search text, with their address. |
| `list_team_members` (List a team's members and owners) | reads | Lists the members of a team with their role: owner, member or guest. |
| `list_teams` (List teams and how many owners each has) | reads | Lists teams with privacy and number of owners, marking those without one. Checks 200 teams by default, at most 1000, one request each. |
| `list_users` (List people) | reads | Lists the people of the organisation, a page at a time, without guests: name, addresses and whether the account is on. |
| `mailbox_sizes` (Show how full each mailbox is) | reads | Lists mailboxes with space, items, quota and last use, from the usage report (Graph beta, 1-2 days late). Names show as codes unless the admin center reveals them. |
| `message_trace_details` (What happened to a message) | reads | Shows each step of one message on its way to one recipient, with the reason when it failed. |
| `onedrive_usage` (Show how much OneDrive space each person uses) | reads | Lists each OneDrive's owner, space used and allotted, files and last use (Graph beta report, 1-2 days late). Names show as codes unless an admin reveals them. |
| `put_back_mail_rule` (Put back an inbox rule) | changes | Makes an inbox rule again from what "Delete an inbox rule" gave back. It gets a new code. Undo uses it. |
| `remove_forwarding_rule` (Delete a mail forwarding rule) | changes | Deletes one of a person's inbox rules, such as one forwarding mail outside. "Find mail forwarded outside the organisation" gives its id. |
| `remove_mail_rule` (Delete an inbox rule) | changes | Deletes one of a person's inbox rules, whatever it does. To only stop it, turn it off. |
| `remove_sharing_link` (Stop a file being shared by link) | changes | Deletes one sharing link from a file or folder, so it stops working. People given access by name keep it. Take its ids from "Find files shared by link". |
| `remove_team_owner` (Stop someone being an owner of a team) | changes | Takes away a person's owner role in a team. They stay in the team as a member. Microsoft refuses to remove a team's last owner. |
| `remove_team_people` (Take people out of a team) | changes | Takes up to 1000 people out of a team in one go. A change that would leave the team without an owner is refused. If the team’s group gets its people from a rule, they come back. |
| `send` (Send an email) | changes | Sends one plain-text email to the recipients given, with up to 5 files of 3 MB in all. It comes from the address in the connection's Send email as. Microsoft accepts the email first and delivers it later, so a wrong recipient only shows in that mailbox. |
| `set_channel_description` (Change a channel's description) | changes | Sets the description of a channel in a team. |
| `set_out_of_office` (Set a person's out-of-office reply) | changes | Turns a person's automatic replies off, on, or scheduled between two times, with messages for people inside and outside the organisation. |
| `set_team_role` (Set someone's role in a team) | changes | Makes a person an owner or a member of a team, or takes them out of it. A guest stays a guest. Microsoft refuses to remove a team's last owner. |
| `share_files` (Give a colleague access to someone's files) | changes | Lets a colleague open and change what is at the top of someone's OneDrive, up to 200 files and folders with all they hold. Skips what they can open already and shortcuts to other people's files. Nobody gets an email. |
| `stop_sharing_files` (Take back access to files) | changes | Takes away the access given by "Give a colleague access to someone's files". Other access stays. |
| `trace_messages` (Trace messages) | reads | Says what became of messages sent or received: delivered, failed, in quarantine or in Junk Email. The last 48 hours unless days are given: at most 10 days at once, up to 90 days back. Days are in UTC. Needs a sender or a recipient. |
| `turn_off_mail_rule` (Turn off an inbox rule) | changes | Turns off one of a person's inbox rules. The rule stays and can be turned on again. |
| `turn_on_mail_rule` (Turn on an inbox rule) | changes | Turns on one of a person's inbox rules that is off. |
| `unarchive_team` (Bring back an archived team) | changes | Restores an archived team so its members can post again. |
| `unshared_files` (Find files a colleague can't open) | reads | Lists what is at the top of someone's OneDrive and a colleague has no access to, checking up to 200 files and folders. Leaves out shortcuts to other people's files. |

**Privacy defaults** on this connector's connections

- credential: `link`, `next_link`
- personal: `added`, `address`, `already_in`, `device_name`, `devices`, `drives`, `email`, `forwarding`, `forwards`, `in_team`, `job_title`, `mailboxes`, `members`, `messages`, `name`, `no_account`, `not_added`, `not_in_team`, `not_removed`, `owner_name`, `owner`, `people`, `recipient`, `recipients`, `rule`, `rules`, `sender`, `sends_to`, `to_user`, `user`, `username`
- identifier: `channel_id`, `device_id`, `drive_id`, `from_ip`, `item_id`, `membership_id`, `message_id`, `permission_id`, `rule_id`, `site_id`, `team_id`, `trace_id`, `user_id`
- text: `description`, `details`, `does`, `external_message`, `failed`, `internal_message`, `item_name`, `missing`, `path`, `reason`, `rule_name`, `subject`, `unless`, `when`
- organisational: `access`, `action`, `active_files`, `added_to_team`, `all_rules`, `allocated_bytes`, `archived`, `bytes`, `changed`, `channel_name`, `channels`, `checked`, `compliance`, `count`, `created`, `domains_known`, `enabled`, `encrypted`, `end`, `event`, `expires`, `external_audience`, `files`, `folder`, `has_archive`, `has_error`, `items`, `kind`, `last_activity`, `last_sync`, `libraries`, `library_name`, `link_protected`, `links`, `manufacturer`, `mode`, `model`, `modified`, `more_people`, `more`, `no_onedrive`, `no_owner`, `not_read`, `open_to`, `order`, `os_version`, `os`, `outside`, `owner_count`, `ownership`, `percent_used`, `previous_role`, `quota_bytes`, `read_only`, `removed`, `role`, `scope`, `seen`, `sent`, `shared`, `shares`, `since`, `site_name`, `sites`, `skipped`, `start`, `state`, `status`, `steps`, `team_name`, `teams_not_read`, `teams`, `time_zone`, `time`, `type`, `until`, `url`, `used_bytes`, `visibility`, `without_mailbox`
- recommended preset for new connections: `hide-people`

## Tested with

- Microsoft 365 API Graph v1.0 and beta reports, with fixtures, not live

The compatibility report of each release lists the results with their dates.
