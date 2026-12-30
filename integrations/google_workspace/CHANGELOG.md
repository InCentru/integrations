# Changelog

## 1.30.0

- Start from a script recognises an old script that works with Google Workspace.
- Needs incentru 0.5.0 or later.

## 1.29.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.28.0

- List, add and remove the other addresses of a person or a group. An address that someone else already has is refused, and nothing changes.
- Create, change and delete a group, and change a member to manager, owner or plain member. A deleted group can't come back, so the approval shows how many people are in it, and you can choose to delete it only when it is empty.
- Set exactly who is in a group: the approval lists who joins and who leaves. At most 1,000 people change at once. When Google refuses every new member, nobody is taken out.
- See a person's groups, directly and through other groups, with their role in each.
- List the people deleted in the last 20 days and bring one back, into the same organisational unit or another. Google allows this only for a super administrator.
- Create, rename, move and delete organisational units. Google deletes only empty ones.
- List the administrator roles and who has each one, then give a role or take it away, for everyone or for one organisational unit, also until a date. The role of the account this connection acts as can't be taken away.
- See which licences are in use and who has them, see one person's licences, and give, take or change a licence. The licences come from Google's published list; any other works by its product ID and SKU ID.
- Every change says when it was already so and then changes nothing. Undo puts back what was there before, a deleted person included. A deleted organisational unit is made again without its settings, and a deleted group can't be put back.
- Search also finds organisational units and administrator roles.
- Administrator roles need one more scope, `https://www.googleapis.com/auth/admin.directory.rolemanagement`, and licences need `https://www.googleapis.com/auth/apps.licensing` with the Enterprise License Manager API turned on. Both stay off until you allow them, and the setup script asks about each.
- A connection that may only look at groups and organisational units says so in the connection check.
- Moving a person to another organisational unit, and deleting a person, first read the account, so the result says what changed.

## 1.27.0

- New task "Lock out whoever took over an account". It shows the sign-ins, app passwords, connected apps, 2-step verification and mail settings of one account. After one approval it sets a new password, signs the person out everywhere, removes the app passwords and connected apps, replaces the backup codes and cleans up the mail settings. You can leave out any step but the password and the sign-out.
- New task "Take a message out of mailboxes": counts a message in the mailboxes you name, then moves it to the bin.
- Sign a person out everywhere, and see their sign-ins of the last days: when, from which IP address and country, how, and whether they failed or looked suspicious to Google.
- List and remove a person's app passwords, and the apps they connected to their Google account.
- See whether someone's 2-step verification is on and how many backup codes are left, make new backup codes, and turn 2-step verification off so they can set it up again. The codes themselves never leave Google: an administrator reads them in the Admin console.
- List a person's Gmail filters, with what each one looks for and does in plain words, and see which ones hide or forward mail. Remove a filter, and put it back.
- See whether a person's mailbox can be read over IMAP and POP, and turn both off or back on.
- List the addresses a person can send mail as, remove one, and add one.
- "Show a person's mail settings" shows all of this together with forwarding, delegates and the out-of-office reply.
- Turning off mail forwarding says when it was already off, and changes nothing then.
- Find a message in a person's mailbox by sender, subject and time: how many there are, and the sender, subject and time of the newest 10. The text of a message is never read.
- Move the messages found to the bin, at most 1,000 at once, and put them back.
- Finding and binning messages is off until you allow the scope `https://www.googleapis.com/auth/gmail.modify`, which the setup script asks about. It opens every mailbox of the organisation, because Google has no smaller one for this.
- Setting a password says who it is for, and so do adding and removing people who can read a mailbox.
- Signing out, app passwords, connected apps and 2-step verification need one more scope, `https://www.googleapis.com/auth/admin.directory.user.security`. Until an administrator allows it, the connection check of an existing connection shows one missing permission; everything else keeps working. Sign-ins use the scope for files shared outside.
- Google Workspace now counts as a system with text that outsiders write, such as the names of connected apps. Once an AI tool has read such text, every change it asks for in the same session waits for a person's approval. You can turn this off for a connection.

## 1.26.1

- Storage per person works for up to 10,000 people, and shared files are found in up to 5,000 log entries of each kind. Both failed with "cost limit exceeded". From about 650 rows this also needs an incentru newer than 0.4.2.
- Finding shared files reads at most 5,000 log entries of each kind, also when more are asked for, and says when there are more.

## 1.26.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.25.0

- The connection check asks Google for each scope, also when Allowed scopes is empty, and names the ones that domain-wide delegation doesn't allow, with the page that fixes it.
- A missing scope for people, groups or organisational units shows as a failed check of its own instead of failing the whole connection check.
- Needs an incentru release that reads declarative language 16.

## 1.24.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.23.0

- People with an administrator role other than super administrator show as administrators too.
- Someone who never signed in no longer shows a last sign-in in 1970.
- What Google doesn't tell about an account is left out instead of shown as no.

## 1.22.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups as an ordinary member. Groups for administrators are given only when you tick them.
- Undoing a removal from a group gives back which of the group's emails the person got.
- Add someone to a group with the emails they get from it.
- Needs an incentru release that reads declarative language 15.

## 1.21.1

- Undoing a new room now deletes it, also when its ID was made from the name.

## 1.21.0

- Send an email, with up to 5 files of 3 MB in all, so that reports and alerts can go out through Google Workspace. It is off until you allow the scope gmail.send and fill in the new field Send email as.
- Google can't limit sending to one mailbox: whoever has the service account key can send as anyone in the organisation. The README says what else you can do.
- With Allowed scopes and Send email as filled in, the connection check says whether email can be sent.

## 1.20.0

- A script does most of the setup: it makes the service account and its key, and shows what to allow in the Admin console. The way without the script is still there.
- incentru can be allowed to only look: put the scopes you allowed in the new field Allowed scopes, and it asks Google for those only.
- With Allowed scopes filled in, the connection check names each scope that is missing, what can't be done without it, and where to add it.
- The help for a refused sign-in gives the address of the page to check.

## 1.19.0

- One address turns on the four Google APIs, and one line holds every scope to paste.
- A link opens the domain-wide delegation page.
- The connection check says that the administrator privileges are missing in its title.
- Shorter setup steps, which say what each scope is for.

## 1.18.0

- Undoing leaves an account that already was on turned on, also after "Turn an account back on".
- Adding someone who is already in a shared drive changes their role, or nothing when they already have it. You can also give an end date.
- Undoing a change in a shared drive gives people and groups back the role and end date they had. Before, everyone came back as a contributor.
- Set a role in a shared drive.

## 1.17.0

- Joins "Someone is joining": makes the account with a first password, which Google asks the person to change, in the organisational unit of a colleague, and adds it to their groups. Groups that give administrator rights are a choice of their own, off unless you turn it on. incentru knows them by their name only, so check the list of groups before you agree.
- Undoing "Create a user" works: it was sent without saying which user.
- Needs an incentru release that reads declarative language 11.

## 1.16.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the group or the shared drive in a form from a list instead of typing its address or id.
- Choose a member's role, a file's access and who can post to, join or see a group from a list. Other values are refused.

## 1.15.0

- More tasks run without an AI tool: find accounts nobody uses, suspend someone who left, list the people in a department and set an out-of-office reply.
- Turning an out-of-office reply on or off can be undone: the reply is put back as it was, including when it was off.
- Suspending an account that is already suspended changes nothing, so undoing it does not turn the account on.
- Undoing "Remove a group member" gives the person back the role they had in the group.

## 1.14.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.13.0

- Some result fields have new names: room_title for a room's name, drive_title for a shared drive's name and messages_mb for the storage Gmail uses. They are still sent to the AI as written.

## 1.12.0

- Watches for routines: accounts nobody has used for 90 days, and people who have used over 90% of their storage.
- The watches have topics, so the ready-made routines pick them up.

## 1.11.0

- Find lists the shared drives, with whether people outside the organisation may be members, whether only members may open their files and whether readers may copy and download, when the drive scope is delegated. A connection without it is still indexed for people and groups.
- "List shared drives" also says who may open each drive's files and whether readers may copy them.

## 1.10.0

- The task that turns a suspended account back on is offered on that account's page while it is suspended. Needs an incentru release that reads declarative language 8.

## 1.9.0

- Watches for routines: accounts that sign in without 2-step verification, and files anyone with the link can open.

## 1.8.0

- A watch for routines: people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.7.0

- Tasks incentru can run for you, after showing you every change and getting your OK: add a person, set a new password, turn a suspended account back on, change someone's groups, give someone's files to a colleague, find files anyone can open and, if you choose, turn off their links, and see who uses the most storage.
- Joins the "Someone is leaving" task: suspends their account, removes them from their groups and, if you choose, gives their Drive files to the person who takes over.
- Suspending an account, adding a person and changing groups can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.6.0

- incentru can now list your Google Workspace people and groups, with who is in each group, on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Lists who is in a group, and shows for each person whether two-step verification is on and when the account was created.

## 1.5.0

- Finds files shared with anyone who has the link or with people outside the organisation, shows who can open a file, and changes or removes a share.
- Gives a person's Drive files to someone else, for example when they leave, and shows how far the hand-over has got.
- Lists shared drives and their members, and adds or removes members.
- Shows how much storage each person uses in Drive and Gmail.
- Shows and turns off a person's mail forwarding, gives or takes away access to their mailbox, and turns their out-of-office reply on or off.
- Lists, adds, changes and deletes rooms and other bookable resources.
- Shows and changes who can post to and join a group, and finds group members from outside the organisation.
- These need more scopes in the domain-wide delegation; the setup steps list them. People and groups work as before without them.

## 1.4.1

- Shows the changes it asks you to approve in Romanian too.

## 1.4.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.3.0

- Before a change runs, the Client shows what it changes, before and after, and whether and how it can be undone.

## 1.2.0

- Offers ready-made requests to start from, such as "Find accounts nobody uses" and "Set a new password for someone".

## 1.1.4

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.1.3

- Says in one plain sentence what an AI can do with Google Workspace.

## 1.1.2

- The connection form explains each setting in plain words and says where to find it in Google Workspace, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Google Workspace.
- Optional settings show their usual value.

## 1.1.1

- The logo is now Google's own mark.

## 1.1.0

First release. The API address can be set under advanced settings, and so can the token address for a service account key that names none, for a proxy or a test server.
