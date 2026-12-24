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
allow less, remove the setup and start again.

## What incentru may do

"Only look" is always included. Choose the others only if you want them.

### Google Workspace

All of these begin with `https://www.googleapis.com/auth/`.

| Choice | Scopes |
|---|---|
| Only look | `admin.directory.user.readonly`, `admin.directory.group.readonly`, `admin.directory.group.member.readonly`, `admin.directory.orgunit.readonly`, `admin.directory.resource.calendar.readonly`, `admin.reports.audit.readonly`, `admin.reports.usage.readonly` |
| People | `admin.directory.user`, `admin.directory.group`, `admin.directory.group.member`, `admin.directory.orgunit` |
| Files | `drive`, `admin.datatransfer` |
| Mail settings | `gmail.settings.basic`, `gmail.settings.sharing` |
| Rooms and group settings | `admin.directory.resource.calendar`, `apps.groups.settings` |

- A scope that changes things takes the place of its `.readonly` one.
- Listing shared drives comes with Files, because Google has no smaller scope for it.
- Seeing mail settings comes with Mail settings: Google's read-only scope for them would also let
  incentru read all mail.
- Google has no read-only scope for group settings.
- Mail settings can't read mail, but forwarding and delegates decide who else gets it. The same goes for
  forwarding in Microsoft 365.

### Microsoft 365 and Entra ID

These are application permissions of Microsoft Graph.

| Choice | Permissions |
|---|---|
| Only look | `User.Read.All`, `GroupMember.Read.All`, `Directory.Read.All`, `LicenseAssignment.Read.All`, `Application.Read.All`, `Reports.Read.All`, `MailboxSettings.Read`, `TeamMember.Read.All`, `Channel.ReadBasic.All`, `DeviceManagementManagedDevices.Read.All` |
| People | `User.ReadWrite.All`, `User-PasswordProfile.ReadWrite.All`, `GroupMember.ReadWrite.All` |
| Files | `Files.ReadWrite.All`, `Sites.Read.All` |
| Mail settings | `MailboxSettings.ReadWrite` |
| Teams | `TeamMember.ReadWrite.All`, `TeamSettings.ReadWrite.All`, `ChannelSettings.ReadWrite.All` |

- Listing SharePoint sites and shared files comes with Files, because those permissions open the files.
- `Group.Read.All` is left out, because it also opens the messages in groups and channels.
- `RoleManagement.ReadWrite.Directory` is left out, because it can make anyone an administrator. Add it
  by hand only if incentru should add people to groups that can hold administrator roles.
- To reset the password of an administrator, or to suspend or delete one, the app also needs a
  directory role such as User Administrator, which you give it by hand.

## What it makes, and who can use it

- **Google:** a project named `incentru-` and eight characters, with the label `incentru-setup`, and in
  it a service account called `incentru` with one key. With `--project`, the account goes into a project
  you already have. A super administrator then allows the account in the Google Admin console, which
  can't be scripted; the script shows what to paste and checks each scope afterwards.
- **Microsoft:** an app registration called `incentru` with the tag `incentru-setup`, for your directory
  only, and a client secret valid for a year. With `--app`, it uses an app you already have. A Global
  Administrator or Privileged Role Administrator then accepts the permissions on Microsoft's page; the
  script checks each one afterwards.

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
and the script shows which one.
