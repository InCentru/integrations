# Changelog

## 1.22.0

- Start from a script recognises an old script that works with Snipe-IT, and fills in the connection from the settings the script gives its commands.
- Needs incentru 0.5.0 or later.

## 1.21.1

- Long lists no longer fail with "cost limit exceeded": audits due (1,000 overdue and 1,000 due), licences that expire (2,000), warranties that end (10,000 assets read, the first 500 to end shown) and consumables that run low (5,000).
- Lists longer than a page no longer leave out some assets, people, licences, models or consumables and repeat others. This happened when many were created in one import or shared a name or a day.

## 1.21.0

- Names with an apostrophe, quotes, `&`, `<` or `>` show as they are written in Snipe-IT: "Ada's laptop", not "Ada&#039;s laptop". This covers devices, people, places, models, licences, consumables and asset tags, and a person is found by a username or email with an apostrophe.
- "Hand out a laptop" and "Take back a device" work for a device with such a name, and say so when Snipe-IT no longer has the device.
- Find an asset also takes the device picked from the list.

## 1.20.0

- With an incentru release that finds a typed thing by its tag, a task finds a device by its asset tag when you type it, also when the device has a name.

## 1.19.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- Needs an incentru release that reads declarative language 20.

## 1.18.0

- Taking a device back can be undone: it goes back to the person, place or device that had it, with its due date. Undoing "Someone is leaving" gives the devices back.
- Check out an asset also takes a place or another device.

## 1.17.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.16.0

- Shows who is a super user, who has a second step set up and when each person last signed in. For someone in a permission group the first is left out, because the list doesn't give the group's rights.

## 1.15.0

- Adding a person says whether they may sign in to Snipe-IT. When they may not, an incentru release that reads this shows no password for Snipe-IT in "Someone is joining" and leaves it out of the welcome message.

## 1.14.1

- Create assets: each detail of an asset has a label, in English and Romanian.

## 1.14.0

- The connection check names the permissions the user lacks. It leaves this out when the user gets permissions from a group, which Snipe-IT doesn't show.
- The setup says that the user needs the right to make API keys, and is shorter.

## 1.13.0

- Allowing or blocking sign-in changes nothing when it already is so. Undoing "Someone is leaving" no longer lets someone sign in who could not before.

## 1.12.0

- Joins "Someone is joining": adds the person and checks the chosen device out to them. They can sign in to Snipe-IT if the colleague can.
- Check a device out or in by picking it. The asset tag still works, but is no longer required: give one of the two.
- Delete a person. Adding a person can be undone.
- Needs an incentru release that reads declarative language 11.

## 1.11.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person in a form from a list instead of typing its id.

## 1.10.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.9.0

- Watches for routines: accounts nobody has used for 90 days, software licences that expire within 30 days, and warranties that end within 30 days.
- "List users" gives when each person last signed in.
- The watches have topics, so the ready-made routines pick them up.

## 1.8.0

- Find lists software licences, with their seats, free seats, expiry, category and manufacturer, when the user may view licences. A user without that permission is still indexed for assets and people.

## 1.7.0

- Joins the ready-made reports with the devices handed out and returned in the period, and a list of those handed out.
- List devices handed out and returned in a period.

## 1.6.0

- Watches for routines: assets due for an audit, licences with seats nobody uses, and licences running out of free seats.
- Needs an incentru release that reads declarative language 7.

## 1.5.0

- Tasks that incentru runs for you after showing every change: hand out a laptop or other device to someone (undone by checking it back in), take a device back, see what someone has, collect everything from someone who left and stop them from signing in, check the warranties that end before a day, and check the audits due and the supplies running low.
- Joins "Someone is leaving": lists what they have, checks each one back in and stops them from signing in to Snipe-IT. You can turn off the check-in or the sign-in step.
- Needs an incentru release that reads declarative language 6.

## 1.4.0

- Finds assets whose warranty ends soon or has ended, and assets whose audit is due or overdue.
- Lists software licences with their free seats and expiry dates, without their product keys, and finds consumables that are running low.
- Creates up to 100 assets at once and says for each one that Snipe-IT refused why, such as an asset tag that is already used. Lists the models and status labels new assets need.
- Waits and tries again when Snipe-IT says too many requests were sent.

## 1.3.0

- incentru can now list your Snipe-IT assets and people on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5, and permission to view users in Snipe-IT.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See what someone has" and "Collect equipment from someone who left".

## 1.0.3

- New connections start with the recommended privacy, Hide personal details only: your AI sees logins, ids and what people wrote, with names, email addresses and phone numbers hidden.

## 1.0.2

- Says in one plain sentence what an AI can do with Snipe-IT.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in Snipe-IT, with a link to the page that makes the key.
- When the connection test fails, it says what went wrong and what to change in Snipe-IT.
- Optional settings show their usual value.

## 1.0.0

First release.
