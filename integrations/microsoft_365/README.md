# Microsoft 365

Check mail forwarding, out-of-office replies, mailbox and OneDrive use, shared links, teams and their owners, and devices in Microsoft 365.

This integration is separate from Entra ID, so a connection that only manages people and groups does not need consent for mail, files, sites and devices. Both can use the same app registration.

## Setup

A script does most of the setup. You run it yourself in Azure Cloud Shell, which needs an Azure subscription; the setup steps below give the line to paste. One run covers both Microsoft 365 and Entra ID. [setup/README.md](../../setup/README.md) says what it makes, who can use that, and how to remove it.

The setup script was checked against the documentation and with stand-ins for Microsoft's commands. It has not been run against a real organisation.

## Permissions

The app signs in with its own Microsoft Graph application permissions, granted with admin consent. Add only the ones for the parts you use: an action whose permission is missing fails on its own and the rest keep working. The connection test shows which parts are allowed.

| For | To look | To change |
|---|---|---|
| People | `User.Read.All` | |
| Mail forwarding and out-of-office replies | `MailboxSettings.Read` | `MailboxSettings.ReadWrite` |
| Mailbox, shared mailbox and OneDrive usage | `Reports.Read.All` | |
| Who can open files | `Files.ReadWrite.All` | `Files.ReadWrite.All` |
| SharePoint sites | `Sites.Read.All` | |
| Teams, and archiving them | `GroupMember.Read.All` and `Directory.Read.All` | `TeamSettings.ReadWrite.All` |
| Team members and owners | `TeamMember.Read.All` | `TeamMember.ReadWrite.All` |
| Channels | `Channel.ReadBasic.All` | `ChannelSettings.ReadWrite.All` |
| Managed devices (needs Intune) | `DeviceManagementManagedDevices.Read.All` | |
| Sending email | | none when limited to one mailbox in Exchange, otherwise `Mail.Send` |

A permission to change something also allows looking at it. Teams can be listed with `GroupMember.Read.All` alone; `Directory.Read.All` lets incentru look up the name of one team.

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
- Forwarding set on a whole mailbox by an administrator in Exchange, and who has access to a shared mailbox, are not available through Microsoft Graph. Check them in the Exchange admin center.
- Finding shared links looks one folder level deep: the top of a OneDrive or document library, or the folder you name.
- Channels are read once a day, because Microsoft gives them one team at a time. A new channel can be picked after the next daily read, or after you refresh the list. Until then, and without `Channel.ReadBasic.All`, type the channel's code.

<!-- generated below: do not edit -->

<a id="microsoft_365"></a>

## Reference

Check mail forwarding, out-of-office replies, mailbox and OneDrive use, shared links, teams and their owners, and devices in Microsoft 365.

Key `microsoft_365`, declarative module, version 1.15.0, published by incentru. Capabilities: test.

**Setup**

1. The quickest way is a script that you run yourself in Azure Cloud Shell, which needs an Azure subscription. It asks what incentru may do, makes the app registration and its client secret, and shows the page where the permissions are accepted. Accepting them takes a Global Administrator or a Privileged Role Administrator. One run also covers Entra ID, with the same app. What it makes, and how to remove it: https://github.com/InCentru/integrations/blob/main/setup/README.md
2. Open https://shell.azure.com, choose Bash and paste this line: curl -fsSL https://raw.githubusercontent.com/InCentru/integrations/7d3465a2ab2a685c14a66904b1dec23cee3a28d9/setup/microsoft.sh -o incentru.sh && bash incentru.sh
3. Copy the whole block the script ends with and paste it into the Client secret field: the app fills in the other fields. If yours doesn't, copy the value of each line into its field: tenant_id is the Directory (tenant) ID, client_id the Application (client) ID, client_secret the Client secret, and mail_from, if you chose to send email, Send email as.
4. Without the script, or without an Azure subscription: open the page with the link by the Application (client) ID field as an administrator who can register applications. Click New registration, type incentru as the name and click Register. Copy the Application (client) ID and the Directory (tenant) ID.
5. Open Certificates & secrets → Client secrets → New client secret, click Add and copy the Value.
6. Open API permissions → Add a permission → Microsoft Graph → Application permissions and add those for the parts you want. People: User.Read.All. Mail forwarding and out-of-office: MailboxSettings.Read to look, MailboxSettings.ReadWrite to change. Mailbox and OneDrive use: Reports.Read.All. Shared files: Files.ReadWrite.All. SharePoint sites: Sites.Read.All. Teams: GroupMember.Read.All and Directory.Read.All (the teams and their names), TeamMember.Read.All to see members or TeamMember.ReadWrite.All to change owners, TeamSettings.ReadWrite.All (archiving), Channel.ReadBasic.All to list channels and ChannelSettings.ReadWrite.All to change them. Devices: DeviceManagementManagedDevices.Read.All.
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
| `archive_team` (Archive a team) | changes | Archives a team: channels become read-only, but its SharePoint site stays open to changes. Nothing is deleted; "Bring back an archived team" undoes it. |
| `find_forwarding` (Find mail forwarded outside the organisation) | reads | Finds inbox rules in everyone's mailboxes that forward mail, marking outside addresses; people without a mailbox are skipped. Admin-set forwarding isn't shown. |
| `get_out_of_office` (Show a person's out-of-office reply) | reads | Reads a person's automatic replies: off, on, or on between two times, with the messages for people inside and outside the organisation. |
| `get_team_member` (See someone's role in a team) | reads | Says whether a person is in a team and as what: owner, member or guest. |
| `list_all_channels` (List the channels of all teams) | reads | Lists the channels of every team with their team, 50 teams at a time by default, at most 100, one request each. For one team, list_channels is quicker. |
| `list_channels` (List a team's channels) | reads | Lists the channels of a team with their description and kind (standard, private or shared), and says whether the team is archived. |
| `list_devices` (List managed devices) | reads | Lists devices managed by Intune: owner, system, compliance and last check-in. Can be limited to one person or to one compliance state. |
| `list_forwarding_rules` (List a person's mail forwarding rules) | reads | Lists one mailbox's inbox rules that forward or redirect mail, with the target addresses. Admin-set forwarding in Exchange is not visible. |
| `list_shared_mailboxes` (List shared mailboxes) | reads | Lists shared mailboxes, space and last use (Graph beta usage report); not who has access. Names show as codes unless the admin center reveals them. |
| `list_sharing_links` (Find files shared by link) | reads | Lists links anyone or the organisation can open in a OneDrive or SharePoint library, one folder level (the top or folder), or for one file. |
| `list_sites` (List SharePoint sites) | reads | Lists SharePoint sites, optionally those whose name matches a search text, with their address. |
| `list_team_members` (List a team's members and owners) | reads | Lists the members of a team with their role: owner, member or guest. |
| `list_teams` (List teams and how many owners each has) | reads | Lists teams with privacy and number of owners, marking those without one. Checks 200 teams by default, at most 1000, one request each. |
| `list_users` (List people) | reads | Lists the people of the organisation, a page at a time, without guests: name, addresses and whether the account is on. |
| `mailbox_sizes` (Show how full each mailbox is) | reads | Lists mailboxes with space, items, quota and last use, from the usage report (Graph beta, 1-2 days late). Names show as codes unless the admin center reveals them. |
| `onedrive_usage` (Show how much OneDrive space each person uses) | reads | Lists each OneDrive's owner, space used and allotted, files and last use (Graph beta report, 1-2 days late). Names show as codes unless an admin reveals them. |
| `remove_forwarding_rule` (Delete a mail forwarding rule) | changes | Deletes one of a person's inbox rules, such as one forwarding mail outside. "Find mail forwarded outside the organisation" gives its id. |
| `remove_sharing_link` (Stop a file being shared by link) | changes | Deletes one sharing link from a file or folder, so it stops working. People given access by name keep it. Take its ids from "Find files shared by link". |
| `remove_team_owner` (Stop someone being an owner of a team) | changes | Takes away a person's owner role in a team. They stay in the team as a member. Microsoft refuses to remove a team's last owner. |
| `send` (Send an email) | changes | Sends one plain-text email to the recipients given, with up to 5 files of 3 MB in all. It comes from the address in the connection's Send email as. Microsoft accepts the email first and delivers it later, so a wrong recipient only shows in that mailbox. |
| `set_channel_description` (Change a channel's description) | changes | Sets the description of a channel in a team. |
| `set_out_of_office` (Set a person's out-of-office reply) | changes | Turns a person's automatic replies off, on, or scheduled between two times, with messages for people inside and outside the organisation. |
| `set_team_role` (Set someone's role in a team) | changes | Makes a person an owner or a member of a team, or takes them out of it. A guest stays a guest. Microsoft refuses to remove a team's last owner. |
| `share_files` (Give a colleague access to someone's files) | changes | Lets a colleague open and change what is at the top of someone's OneDrive, up to 200 files and folders with all they hold. Skips what they can open already and shortcuts to other people's files. Nobody gets an email. |
| `stop_sharing_files` (Take back access to files) | changes | Takes away the access given by "Give a colleague access to someone's files". Other access stays. |
| `unarchive_team` (Bring back an archived team) | changes | Restores an archived team so its members can post again. |
| `unshared_files` (Find files a colleague can't open) | reads | Lists what is at the top of someone's OneDrive and a colleague has no access to, checking up to 200 files and folders. Leaves out shortcuts to other people's files. |

**Privacy defaults** on this connector's connections

- credential: `link`, `next_link`
- personal: `address`, `device_name`, `devices`, `drives`, `email`, `forwarding`, `forwards`, `job_title`, `mailboxes`, `members`, `name`, `owner_name`, `owner`, `recipients`, `rules`, `to_user`, `user`
- identifier: `channel_id`, `device_id`, `drive_id`, `item_id`, `membership_id`, `permission_id`, `rule_id`, `site_id`, `team_id`, `user_id`
- text: `description`, `external_message`, `failed`, `internal_message`, `item_name`, `missing`, `rule_name`
- organisational: `access`, `active_files`, `added_to_team`, `all_rules`, `allocated_bytes`, `archived`, `changed`, `channel_name`, `channels`, `checked`, `compliance`, `count`, `created`, `enabled`, `encrypted`, `end`, `expires`, `external_audience`, `files`, `folder`, `has_archive`, `items`, `kind`, `last_activity`, `last_sync`, `link_protected`, `links`, `manufacturer`, `mode`, `model`, `modified`, `more_people`, `more`, `no_onedrive`, `no_owner`, `os_version`, `os`, `outside`, `owner_count`, `ownership`, `percent_used`, `previous_role`, `quota_bytes`, `removed`, `role`, `scope`, `sent`, `shared`, `site_name`, `sites`, `skipped`, `start`, `team_name`, `teams_not_read`, `teams`, `time_zone`, `type`, `url`, `used_bytes`, `visibility`, `without_mailbox`
- recommended preset for new connections: `hide-people`

## Tested with

- Microsoft 365 API Graph v1.0 and beta reports, with fixtures, not live

The compatibility report of each release lists the results with their dates.
