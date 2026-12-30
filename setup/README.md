# Setup scripts

Two scripts that do most of the work of connecting incentru to Google Workspace, and to Microsoft 365
and Entra ID. You run one yourself, as an administrator, in the provider's own shell in the browser.
There is nothing to install, and incentru never runs them. Each is one file you can read first.

| Script | Connects | Where to run it |
|---|---|---|
| [google_workspace.sh](google_workspace.sh) | Google Workspace | [Google Cloud Shell](https://shell.cloud.google.com), or any terminal with `gcloud`, `jq`, `curl` and `openssl` |
| [microsoft.sh](microsoft.sh) | Microsoft 365 and Entra ID | [Azure Cloud Shell](https://shell.azure.com), which needs an Azure subscription, or any terminal with `az` and `jq` |

**Not run for real.** The scripts were checked against Google's and Microsoft's documentation, and
tested with stand-ins for their commands. They have not been run against a real organisation.

## Run one

Save the script as a file and run it, because it asks questions:

```sh
bash incentru.sh           # set up, or add to an earlier setup
bash incentru.sh remove    # take away what the script made
bash incentru.sh --help    # the other choices
```

It asks what incentru may do, shows what it will make and every permission it will ask for, and does
nothing until you answer `y`. It ends with a block of text such as this, to paste into incentru. Each
line is one field of the connection's form.

```
----- incentru: microsoft_365, entra_id -----
tenant_id: 11111111-1111-1111-1111-111111111111
client_id: 22222222-2222-2222-2222-222222222222
client_secret: ...
----- end -----
```

**Run it again** to allow more: it finds what it made before, adds what is missing and makes no second
key or secret unless you ask with `--new-key` or `--new-secret`. It never takes a permission away. To
allow less, remove the setup and start again. When a newer script can allow more for something you chose
before, it leaves that as it is until you choose it again.

## What incentru may do

"Only look" is always included. Choose the others only if you want them.

### Google Workspace

All of these begin with `https://www.googleapis.com/auth/`.

| Choice | Scopes |
|---|---|
| Only look | `admin.directory.user.readonly`, `admin.directory.group.readonly`, `admin.directory.group.member.readonly`, `admin.directory.orgunit.readonly`, `admin.directory.resource.calendar.readonly`, `admin.reports.audit.readonly`, `admin.reports.usage.readonly` |
| People | `admin.directory.user`, `admin.directory.group`, `admin.directory.group.member`, `admin.directory.orgunit`, `admin.directory.user.security` |
| Files | `drive`, `admin.datatransfer` |
| Mail settings | `gmail.settings.basic`, `gmail.settings.sharing` |
| Rooms and group settings | `admin.directory.resource.calendar`, `apps.groups.settings` |
| Send email | `gmail.send` |
| Find and bin messages | `gmail.modify` |
| Administrator roles | `admin.directory.rolemanagement` |
| Licences | `apps.licensing` |

- A scope that changes things takes the place of its `.readonly` one.
- Listing shared drives comes with Files, because Google has no smaller scope for it.
- Seeing mail settings comes with Mail settings: Google's read-only scope for them would also let
  incentru read all mail.
- Google has no read-only scope for group settings.
- `admin.directory.user.security` is for signing people out, their app passwords, the apps they gave
  access to, backup codes and turning off 2-step verification. Google has no read-only form of it.
- Mail settings can't read mail, but forwarding and delegates decide who else gets it. The same goes for
  forwarding in Microsoft 365.

### Microsoft 365 and Entra ID

These are application permissions of Microsoft Graph.

| Choice | Permissions |
|---|---|
| Only look | `User.Read.All`, `GroupMember.Read.All`, `Directory.Read.All`, `LicenseAssignment.Read.All`, `Application.Read.All`, `Reports.Read.All`, `MailboxSettings.Read`, `TeamMember.Read.All`, `Channel.ReadBasic.All`, `DeviceManagementManagedDevices.Read.All`, `AuditLog.Read.All`, `UserAuthenticationMethod.Read.All` |
| People | `User.ReadWrite.All`, `User-PasswordProfile.ReadWrite.All`, `GroupMember.ReadWrite.All`, `User.RevokeSessions.All`, `User.DeleteRestore.All`, `Device.ReadWrite.All` |
| Files | `Files.ReadWrite.All`, `Sites.Read.All` |
| Mail settings | `MailboxSettings.ReadWrite`, `ExchangeMessageTrace.Read.All` |
| Teams | `TeamMember.ReadWrite.All`, `TeamSettings.ReadWrite.All`, `ChannelSettings.ReadWrite.All`, `Team.Create` |
| Send email | none when limited to one mailbox, otherwise `Mail.Send` |
| Ways of signing in | `UserAuthenticationMethod.ReadWrite.All` |
| Groups | `Group.ReadWrite.All` |
| Admin roles | `RoleManagement.ReadWrite.Directory` |

- Listing SharePoint sites and shared files comes with Files, because those permissions open the files.
- **The last three choices are powerful**, and what the secret can do then goes far beyond what incentru
  does with it. Choose one only if you need it:
  - With **Ways of signing in**, whoever has the secret can make a temporary pass and get into anyone's
    account.
  - With **Groups**, whoever has the secret can also read and change the messages and calendars of groups.
    Microsoft has no smaller permission for making and deleting groups. Changing who is in a group needs only
    People.
  - With **Admin roles**, whoever has the secret can make anyone an administrator, and the app itself too.
    It is also what incentru needs to add people to groups that can hold administrator roles.
- `Group.Read.All` is left out, because it also opens the messages in groups and channels.
- Sign-ins are shown only if your organisation has Microsoft Entra ID P1 or P2.
- Mail settings shows who wrote to whom, when, and the subject of each message, but not what is in it. For
  this Microsoft's own app `8bd644d1-64a1-4d4b-ae52-2e0cbf64e373` has to be in your directory, and the script
  adds it. It can take some hours until it answers.
- To reset the password of an administrator, or to suspend or delete one, the app also needs a
  directory role such as User Administrator, which you give it by hand.

### Send email

With this choice reports and alerts can go out through the connection. The script asks for the address
they come from, and gives it back in the block as `mail_from`, for the field **Send email as**. incentru
sends only as that address, but the permission itself can cover more:

- **Google** can't limit it. Whoever has the key can send email as anyone in your organisation, without
  being able to read any. If that is too much, leave this out and use incentru's email connection with an
  app password of the one mailbox.
- **Microsoft** can limit it to one mailbox, in Exchange, and the script suggests that. It then leaves
  `Mail.Send` out of the app's permissions and shows the commands an Exchange Administrator runs in
  PowerShell. They allow sending through
  [RBAC for Applications](https://learn.microsoft.com/en-us/exchange/permissions-exo/application-rbac):

  ```powershell
  Connect-ExchangeOnline
  New-ServicePrincipal -AppId CLIENT_ID -ObjectId OBJECT_ID -DisplayName incentru
  $id = (Get-Mailbox 'reports@example.org' -ErrorAction Stop).ExternalDirectoryObjectId; $id
  New-ManagementScope -Name 'incentru sends email' -RecipientRestrictionFilter "ExternalDirectoryObjectId -eq '$id'"
  New-ManagementRoleAssignment -App OBJECT_ID -Role 'Application Mail.Send' -CustomResourceScope 'incentru sends email'
  Test-ServicePrincipalAuthorization -Identity CLIENT_ID -Resource 'reports@example.org'
  ```

  - `OBJECT_ID` is the object ID shown under **Enterprise applications**, not the one under App
    registrations.
  - On your own computer, `Install-Module ExchangeOnlineManagement` comes first. Azure Cloud Shell has it.
  - If a command shows an error, solve that before you run the next one.
  - Run the test for a second mailbox too. `InScope` has to be `True` for yours and `False` for the other.
  - A change takes 30 minutes to 2 hours to work. The test doesn't wait for that.
  - **Don't also accept `Mail.Send` in Entra.** The two add up, so the app could send as anyone again. If
    the app has it already, the script says so, and you take it away by hand.
  - To send from another mailbox later, run the line that begins with `$id` for it, and then:

    ```powershell
    Set-ManagementScope 'incentru sends email' -RecipientRestrictionFilter "ExternalDirectoryObjectId -eq '$id'"
    ```

  - For a new app and the same mailbox, leave out the lines with `$id` and `New-ManagementScope`: the scope
    is still there.
  - The script can't see this limit when you run it again. Choose Send email again to see the commands.

### Find and bin messages

With this choice incentru can look for a message by sender, subject and date in the mailboxes you name,
move it to the bin, and put it back. It is for a message that should not have arrived, such as one sent
from an account that somebody else took over.

Google has no smaller permission that does this, and can't limit it to some mailboxes. **Whoever has the
key can read, change and send the mail of everyone in your organisation.** Leave it out unless you need
it. You can run the script again to add it on the day you do.

### Administrator roles and licences

These two are for Google Workspace. Leave them out unless you need them; you can run the script again to
add them later.

- **Administrator roles:** incentru can show who has which administrator role, give one and take one
  away. **Whoever has the key can make anyone an administrator**, a super administrator too. If you only
  want to look, add `admin.directory.rolemanagement.readonly` by hand instead of choosing this: in
  the Google Admin console and in the connection's field **Allowed scopes**.
- **Licences:** incentru can show who has which licence, give one, change it for another of the same
  product and take it away. Giving a licence can cost money, and taking one away can delete the data it
  kept, such as what Vault holds. Google has no permission that only looks at licences.

Google also looks at the administrator incentru signs in as: only a super administrator can give and take
roles, and licences need the privilege **License management**.

## What it makes, and who can use it

- **Google:** a project named `incentru-` and eight characters, with the label `incentru-setup`, and in
  it a service account called `incentru` with one key. With `--project`, the account goes into a project
  you already have. A super administrator then allows the account in the Google Admin console, which
  can't be scripted; the script shows what to paste and checks each scope afterwards.
- **Microsoft:** an app registration called `incentru` with the tag `incentru-setup`, for your directory
  only, and a client secret valid for a year. With `--app`, it uses an app you already have. A Global
  Administrator or Privileged Role Administrator then accepts the permissions on Microsoft's page; the
  script checks each one afterwards. With Mail settings the script also adds Microsoft's own app for
  message traces to your directory.

The key or secret is written only to a private temporary folder, in memory where the system has one, and
deleted when the script ends. It is shown once. If you stop before it was shown, the script deletes it at
the provider too.

Whoever owns the project or the app, or has a key or secret of it, can do everything you allow it. So when
the script finds an earlier setup, it shows its age, its keys and who else has access, and asks before
using it. Whoever manages the folder or organisation a Google project is in has access too, and isn't in
that list. If you don't recognise a setup, make a new one.

## If your organisation blocks keys or secrets

Google blocks service account keys by default in organisations made since May 2024. The script then stops
and shows the commands that allow them in this one project. Microsoft organisations can have a similar
rule for client secrets. The scripts never change such a rule themselves. Run the script again after the
exception is made: it goes on from there.

## Remove it

`bash incentru.sh remove` shows what it found and deletes it after you type its ID: the project, or only
the service account when the project was yours or is used for something else; or the app. Google and
Microsoft keep deleted ones for 30 days. The entry in the Google Admin console has to be deleted by hand,
and the script shows which one. If you limited sending email in Exchange, the scope `incentru sends email`
stays there: `Remove-ManagementScope 'incentru sends email'` deletes it. Microsoft's app for message traces stays too,
because something else may use it: `az ad sp delete --id 8bd644d1-64a1-4d4b-ae52-2e0cbf64e373` takes it out
of your directory.
