# Changelog

## 1.18.0

- Start from a script recognises an old script that works with Microsoft 365, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.17.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.16.0

- **Inbox rules.** List every inbox rule of a person, with what it looks for and what it does in words, and turn one off, turn it on or delete it. Rules an app made can't be changed.
- Deleting a mail forwarding rule can be undone. The rule is made again and gets a new code.
- **Message trace.** See what became of messages somebody sent or received in the last 90 days, and why one failed. An administrator turns the trace on once; the README says how.
- **Teams.** Create a team, compare a list of people with a team, and add or take out up to 1,000 people at once.
- **Files shared outside.** Walk a whole SharePoint library or OneDrive and list what is open to anyone, to guests or to addresses of other domains.
- The connection check shows whether the app may trace messages and create teams.
- Message trace needs the new permission ExchangeMessageTrace.Read.All, and creating teams needs Team.Create. The rest works with the ones you have.
- Needs an incentru release that reads declarative language 20.

## 1.15.0

- Pick the channel whose description to change from a list. Its team is filled in, and a channel of another team is refused.
- Typing the channel's code still works, for example when the app can't list channels.
- List the channels of all teams, with the team each one is in.
- incentru reads the list of channels once a day. It needs the permission Channel.ReadBasic.All; without it, the other lists keep working.
- Needs an incentru release that reads declarative language 19.

## 1.14.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.
- Its fixes say where in the Microsoft Entra admin center to add a permission.

## 1.13.0

- When Microsoft 365 doesn't say whether an account is on, that is left out instead of shown as no.

## 1.12.1

- Take back access to files: the help of each file and access is translated into Romanian.

## 1.12.0

- Send an email, with up to 5 files of 3 MB in all, so that reports and alerts can go out through Microsoft 365. It is off until you allow it and fill in the new field Send email as.
- The app can be limited to that one mailbox, in Exchange. The README and the setup script show the commands.
- The connection check says when the app may send email as anyone in the organisation.

## 1.11.0

- A script does most of the setup: it makes the app registration and its client secret, and shows the page where the permissions are accepted. The way without the script is still there.
- The connection check tells looking from changing for mail settings, team members and channels, also checks that people can be listed, and links to the page of the app where a permission is added.
- GroupMember.Read.All is enough to list teams. An app that has Group.Read.All keeps working.
- Errors name the smaller permission when only looking was refused: MailboxSettings.Read, TeamMember.Read.All or GroupMember.Read.All.

## 1.10.0

- The connection check names the missing permission in its title.
- A link opens App registrations.
- The setup says what each permission is for.

## 1.9.1

- "Archive a team" no longer offers to make the team's SharePoint site read-only: Microsoft does not support that option for apps, so it had no effect. The form now says that the site stays open to changes.

## 1.9.0

- Making someone an owner of a team who already is one, or taking the role from someone who is not an owner, changes nothing and is no longer an error.
- Undoing "Give a team an owner" takes someone who was not in the team out of it again.
- People are found by their sign-in address also when their email address is a different one.
- Archiving a team that already is archived, or bringing back one that is not, leaves it as it is when you undo it.
- Before a change to a team's owners, incentru shows the role the person has now, also for a guest.
- See someone's role in a team, and set it.

## 1.8.0

- Joins "Someone is leaving": sets an automatic reply that names who takes over, and lets them open the files in the person's OneDrive. Both can be undone. The files still go when the account is deleted: copy what has to stay. Write the reply's text in the connection's advanced settings.
- incentru lists the people of your organisation.
- Give a colleague access to someone's files, see what they can't open, and take the access back.
- Turning the automatic reply off can also set its messages and who outside gets them, and a reply can be only for people outside.
- Waits and tries again when Microsoft asks it to slow down.
- Needs an incentru release that reads declarative language 9.

## 1.7.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the team or the SharePoint site in a form from a list instead of typing its id.
- The kind of automatic reply, who outside gets it, the report period and the device state are fixed choices.

## 1.6.0

- More tasks run without an AI tool: find mail forwarded outside the organisation and find teams without an owner.
- New task: give a team an owner.

## 1.5.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.4.0

- The watches have topics, so the ready-made routines pick them up.

## 1.3.0

- Watches for routines: mailboxes and OneDrive spaces that are nearly full.
- Needs an incentru release that reads declarative language 7.

## 1.2.0

- Tasks incentru can run for you: see who uses the most OneDrive space, and find the files in a person's OneDrive or a SharePoint site that anyone, or anyone in the organisation, can open by link. Both only read; nothing is changed.
- Needs an incentru release that reads declarative language 6.

## 1.1.0

incentru can now list your shared mailboxes, SharePoint sites and Teams, with each team's members, on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.

The actions that list shared mailboxes, sites, teams and team members can now return one page at a time (`one_page`) and continue with the `next_link` they give back.

## 1.0.0

First release.
