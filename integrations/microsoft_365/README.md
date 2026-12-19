# Microsoft 365

Check mail forwarding, out-of-office replies, mailbox and OneDrive use, shared links, teams and their owners, and devices in Microsoft 365.

This integration is separate from Entra ID, so a connection that only manages people and groups does not need consent for mail, files, sites and devices. Both can use the same app registration.

## Permissions

The app signs in with its own Microsoft Graph application permissions, granted with admin consent. Add only the ones for the parts you use: an action whose permission is missing fails on its own and the rest keep working. The connection test shows which parts are allowed.

| For | Application permission |
|---|---|
| Looking through people's mailboxes | `User.Read.All` |
| Mail forwarding rules and out-of-office replies | `MailboxSettings.ReadWrite` |
| Mailbox, shared mailbox and OneDrive usage | `Reports.Read.All` |
| Files shared by link | `Files.ReadWrite.All` |
| SharePoint sites | `Sites.Read.All` |
| Teams | `Group.Read.All` |
| Team members and owners | `TeamMember.ReadWrite.All` |
| Archiving teams | `TeamSettings.ReadWrite.All` |
| Channels | `Channel.ReadBasic.All` and `ChannelSettings.ReadWrite.All` |
| Managed devices (needs Intune) | `DeviceManagementManagedDevices.Read.All` |

## What it does not see

- Mailbox and OneDrive usage come from Microsoft's usage reports, read through the Microsoft Graph beta reports endpoint. Microsoft fills them a day or two late. They show codes instead of names until "Display concealed user, group, and site names in all reports" is turned off in the Microsoft 365 admin center → Settings → Org settings → Reports.
- Forwarding set on a whole mailbox by an administrator in Exchange, and who has access to a shared mailbox, are not available through Microsoft Graph. Check them in the Exchange admin center.
- Finding shared links looks one folder level deep: the top of a OneDrive or document library, or the folder you name.

<!-- generated below: do not edit -->

<a id="microsoft_365"></a>

## Reference

Check mail forwarding, out-of-office replies, mailbox and OneDrive use, shared links, teams and their owners, and devices in Microsoft 365.

Key `microsoft_365`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to the Microsoft Entra admin center as an administrator who can register applications.
2. Open Entra ID → App registrations → New registration, name it incentru, and click Register. Copy the Application (client) ID and the Directory (tenant) ID from the Overview page.
3. Open Certificates & secrets → Client secrets → New client secret, click Add and copy the Value.
4. Open API permissions → Add a permission → Microsoft Graph → Application permissions and add User.Read.All, MailboxSettings.ReadWrite, Reports.Read.All, Files.ReadWrite.All, Sites.Read.All, Group.Read.All, TeamMember.ReadWrite.All, TeamSettings.ReadWrite.All, Channel.ReadBasic.All, ChannelSettings.ReadWrite.All and DeviceManagementManagedDevices.Read.All. Leave out the ones for parts you do not want an AI to reach.
5. Click Grant admin consent for your organisation.
6. To see people's names in the mailbox and OneDrive reports, open the Microsoft 365 admin center → Settings → Org settings → Reports and turn off "Display concealed user, group, and site names in all reports".
7. Paste the tenant ID, the client ID and the secret value here.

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
| `add_team_owner` (Make someone an owner of a team) | changes | Makes a person an owner of a team. A member becomes an owner; a person not in the team is added as an owner. |
| `archive_team` (Archive a team) | changes | Archives a team: its channels become read-only and it moves to the archived teams list. Nothing is deleted, and it can be brought back with unarchive_team. |
| `find_forwarding` (Find mail forwarded outside the organisation) | reads | Goes through people's mailboxes and lists every inbox rule that forwards or redirects mail, marking addresses outside the organisation. An address is inside when its domain is the person's own domain or one of internal_domains. Reads one mailbox per person, up to max_people (200 by default, at most 1000); people without a mailbox are counted and skipped. Mailbox-level forwarding set by an administrator in Exchange is not visible here. |
| `get_out_of_office` (Show a person's out-of-office reply) | reads | Reads a person's automatic replies: off, on, or on between two times, with the messages for people inside and outside the organisation. |
| `list_channels` (List a team's channels) | reads | Lists the channels of a team with their description and kind (standard, private or shared), and says whether the team is archived. |
| `list_devices` (List managed devices) | reads | Lists the phones, tablets and computers managed by Intune with their owner, operating system, compliance and when they last checked in. Can be limited to one person's devices or to devices that are not compliant. |
| `list_forwarding_rules` (List a person's mail forwarding rules) | reads | Lists the inbox rules of one mailbox that forward or redirect mail, with the addresses they send it to. Rules that only move or flag mail are left out. Mailbox-level forwarding set by an administrator in Exchange is not visible here. |
| `list_shared_mailboxes` (List shared mailboxes) | reads | Lists the shared mailboxes, with the space each uses and when it was last used, from the Microsoft 365 usage report (uses the Microsoft Graph beta reports endpoint). Who has access to a shared mailbox is not available through Microsoft Graph. Names are replaced by codes unless concealed names are turned off in the Microsoft 365 admin center (Settings → Org settings → Reports). |
| `list_sharing_links` (Find files shared by link) | reads | Lists the sharing links on the files and folders of a person's OneDrive or a SharePoint site's document library that anyone, or anyone in the organisation, can open. It looks one folder level deep: the top of the library, or the folder given; give a folder to look further down. Or give drive_id and item_id to see the links of one file. Checks up to max_items files (200 by default, at most 1000), one request each. |
| `list_sites` (List SharePoint sites) | reads | Lists SharePoint sites, optionally those whose name matches a search text, with their address. |
| `list_team_members` (List a team's members and owners) | reads | Lists the members of a team with their role: owner, member or guest. |
| `list_teams` (List teams and how many owners each has) | reads | Lists the teams in Microsoft Teams with their privacy and number of owners, and marks teams that have no owner. Counting owners takes one request per team, so it checks up to max_items teams (200 by default, at most 1000). |
| `mailbox_sizes` (Show how full each mailbox is) | reads | Lists every mailbox with the space it uses, its item count, its quota and when it was last used, from the Microsoft 365 usage report of the last period (uses the Microsoft Graph beta reports endpoint). Microsoft fills the report a day or two late. Names are replaced by codes unless concealed names are turned off in the Microsoft 365 admin center (Settings → Org settings → Reports). |
| `onedrive_usage` (Show how much OneDrive space each person uses) | reads | Lists every OneDrive with its owner, the space used and allotted, its file counts and when it was last used, from the Microsoft 365 usage report (uses the Microsoft Graph beta reports endpoint). Microsoft fills the report a day or two late. Names are replaced by codes unless concealed names are turned off in the Microsoft 365 admin center (Settings → Org settings → Reports). |
| `remove_forwarding_rule` (Delete a mail forwarding rule) | changes | Deletes one inbox rule from a person's mailbox, such as a rule that forwards mail outside. Take the rule_id from list_forwarding_rules or find_forwarding. |
| `remove_sharing_link` (Stop a file being shared by link) | changes | Deletes one sharing link from a file or folder, so the link stops working. People given access by name keep it. Take drive_id, item_id and permission_id from list_sharing_links. |
| `remove_team_owner` (Stop someone being an owner of a team) | changes | Takes away a person's owner role in a team. They stay in the team as a member. Microsoft refuses to remove a team's last owner. |
| `set_channel_description` (Change a channel's description) | changes | Sets the description of a channel in a team. |
| `set_out_of_office` (Set a person's out-of-office reply) | changes | Turns a person's automatic replies off, on, or on between two times (scheduled), with a message for people inside the organisation and one for people outside. |
| `unarchive_team` (Bring back an archived team) | changes | Restores an archived team so its members can post again. |

**Privacy defaults** on this connector's connections

- credential: `link`, `next_link`
- personal: `address`, `device_name`, `devices`, `drives`, `email`, `forwarding`, `forwards`, `mailboxes`, `members`, `name`, `owner_name`, `owner`, `rules`, `user`
- identifier: `channel_id`, `device_id`, `drive_id`, `item_id`, `membership_id`, `permission_id`, `rule_id`, `site_id`, `team_id`, `user_id`
- text: `description`, `external_message`, `internal_message`, `item_name`, `rule_name`
- organisational: `access`, `active_files`, `added_to_team`, `all_rules`, `allocated_bytes`, `archived`, `channel_name`, `channels`, `checked`, `compliance`, `count`, `created`, `enabled`, `encrypted`, `end`, `expires`, `external_audience`, `files`, `folder`, `has_archive`, `items`, `kind`, `last_activity`, `last_sync`, `link_protected`, `links`, `manufacturer`, `mode`, `model`, `modified`, `more_people`, `more`, `no_owner`, `os_version`, `os`, `outside`, `owner_count`, `ownership`, `percent_used`, `quota_bytes`, `removed`, `role`, `scope`, `site_name`, `sites`, `start`, `team_name`, `teams`, `time_zone`, `type`, `url`, `used_bytes`, `visibility`, `without_mailbox`
- recommended preset for new connections: `hide-people`

## Tested with

- Microsoft 365 API Graph v1.0 and beta reports, with fixtures, not live

The compatibility report of each release lists the results with their dates.
