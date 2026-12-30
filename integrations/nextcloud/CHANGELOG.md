# Changelog

## 1.20.0

- Start from a script recognises an old script that works with Nextcloud.
- Needs incentru 0.5.0 or later.

## 1.19.0

- A task that goes through a list works on several things at the same time, so a long list is done sooner.
- Needs incentru 0.5.0 or later.

## 1.18.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.17.0

- The words of the connection check show in Romanian.
- The check shows who the account is next to "Signed in", and its fixes are whole sentences.

## 1.16.0

- For a person the connected account may not see, Nextcloud gives only the name of the account. Being an administrator is then left out instead of shown as no.

## 1.15.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. The admin group is given only when you tick it, and groups that come from a directory such as LDAP are left as they are.
- Before a group change, incentru shows the group and whether the person is in it.
- See if someone is in a group, and see which groups can be changed.
- Who is in which group is read together with the people, which takes far fewer requests on a server with many groups.
- Needs an incentru release that reads declarative language 15.

## 1.14.1

- Undoing a new public link now removes it.

## 1.14.0

- Connect with one button: approve incentru in Nextcloud, and there is no password to copy.
- The setup said an app password is enough to manage people. It isn't: Nextcloud 34 and 35 refuse those changes, and changes to groups and apps, unless the connection has the account's own password. The form, the connection check and the error now say so.
- The connection check says whether the account can change people, groups and apps.
- incentru recognises a Nextcloud server from its address.
- Needs an incentru release that reads declarative language 13.

## 1.13.0

- Turning an app on or off leaves it as it is when it already was so, and undoing then changes nothing.
- Undoing no longer opens an app to everyone that was on only for some groups. Nextcloud lets no program limit an app to groups, so incentru says to set it in Nextcloud instead.
- Turning off an app that does not exist is an error.
- Before an app is turned on or off, incentru shows whether it is on for everyone or only for some groups.
- See if an app is on, and set an app on or off.

## 1.12.0

- Disabling or enabling an account, and adding someone to a group or taking them out, says when nothing needed to change. Undoing "Someone is leaving" no longer turns on an account that was off before.
- Each of these can be undone when run as a single action.

## 1.11.0

- Joins "Someone is joining": makes the account with a first password and adds it to the groups of a colleague. The admin group is a choice of its own, off unless you turn it on. Undoing deletes the account and its files.
- Creating a person can be undone.
- Needs an incentru release that reads declarative language 11.

## 1.10.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person, the group or the share in a form from a list instead of typing its id.

## 1.9.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.8.0

- A watch for routines: accounts nobody has used for 90 days.
- The watches have topics, so the ready-made routines pick them up.

## 1.7.0

- A watch for routines: people who have used nearly all their storage.

## 1.6.0

- Watches for routines: new public links, which anyone with the link can open, and people who were made admins.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks that incentru runs for you after showing every change: see who is in a group, create an account (with a password or an email link, and a group), disable the account of someone who left, change someone's groups, see who uses the most storage, and list the files anyone can open through a public link, with a choice to remove those links (off unless you turn it on, since a removed link can't be brought back).
- Joins "Someone is leaving": disables their account and removes them from their groups. Both can be undone.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- incentru can now list your Nextcloud people, groups and shared files on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Find people now also shows when each person last signed in.

## 1.3.0

- Checks the server: version, whether an update is out, free space, accounts and active people, files, shares and public links, and apps with updates.
- Lists apps and turns them on or off.
- Shows how much storage each person uses against their quota.
- Lists, reads, makes and removes the connection account's shares and public links, and changes when a share ends.
- Lists a folder of the connection account with file and folder sizes.

## 1.2.1

- Corrects some of the Romanian wording.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See who is in a group" and "Create an account".

## 1.0.5

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.4

- Says in one plain sentence what an AI can do with Nextcloud.

## 1.0.3

- The connection form explains each setting in plain words and says where to find it in Nextcloud, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Nextcloud.
- Optional settings show their usual value.

## 1.0.2

- The logo is now Nextcloud's own mark.

## 1.0.1

- `find_users` lists people in the order of their user ids, the same on every run.

## 1.0.0

First release.
