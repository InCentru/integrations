# Changelog

## 1.12.0

- Start from a script recognises an old script that works with Dropbox.
- Needs incentru 0.5.0 or later.

## 1.11.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.10.0

- When Dropbox doesn't give someone's roles, being an administrator is left out instead of shown as no.

## 1.9.0

- The list of shared links says when there are more people or links than it read, and what it leaves out is not noted as removed.

## 1.8.0

- When the Dropbox app lacks a permission, the error and the connection check name it.

## 1.7.0

- Suspending someone who already is suspended, or letting back in someone who is active, changes nothing and says so. Undoing never lets in someone who was suspended before.
- Someone who is not in the team gives "not found".

## 1.6.0

- Joins "Someone is leaving": suspends the account. Removing the person and giving their files to who takes over is a choice of its own, off unless you turn it on, because it can't be undone here.

## 1.5.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person or the shared link in a form from a list instead of typing an address.

## 1.4.0

- Every task now runs without an AI tool, including: check how full the team space is and who uses the most, and find a file in someone's Dropbox.

## 1.3.0

- Suspending someone, letting them back in, and removing them from the team are tasks with steps: pick the person, see their name and status, then make the change. Removing can give their files to a colleague or keep them in a free Basic account. A step that has nothing to do, such as suspending someone already suspended, is skipped.
- Remove someone's shared link as a task with steps: pick the owner and the link, see it, then remove it.
- Find links anyone can open runs as a step and shows the links with their owner and expiry.

## 1.2.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.1.0

- Watches for routines: files that anyone with the link can open, and team space that is over 90% full.
- Needs an incentru release that reads declarative language 7.

## 1.0.0

First release.

- Connects by signing in with your own Dropbox app, so no long-lived key has to be copied.
- Lists the members of a Dropbox Business team with their status, role and storage, and shows one member.
- Shows how much of the team's space is used, and how much a member uses.
- Lists shared links per member or for everyone, showing whether anyone with the link can open it and when it expires, and removes a link.
- Finds files and folders by name in a member's Dropbox.
- Suspends and unsuspends members, and removes a member either by moving their files to a colleague or by keeping them as a free Basic account. Removing a member always waits for your approval.
- Offers ready-made requests to start from.
