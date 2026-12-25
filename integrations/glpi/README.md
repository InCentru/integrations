# GLPI

Look after your GLPI tickets, devices and licences, hand out and take back equipment, and manage people and groups.

## Someone is joining

The new account gets the profile GLPI gives to new people (Self-Service, unless your GLPI has another default), the groups of the
colleague you pick, and the device you pick. The colleague's profile isn't copied, because a profile is what gives administrator
rights in GLPI: change it in GLPI, under Administration → Users, when the person needs more.

Undoing it takes the device back and moves the account to the trash of GLPI. Its login stays in use until the account is deleted
from the trash.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in, as an ordinary member. Groups for administrators are given only when you tick that step, and profiles stay as they are. Groups
that GLPI fills from a directory, such as LDAP, are left as they are: change them there.

<!-- generated below: do not edit -->

<a id="glpi"></a>

## Reference

Look after your GLPI tickets, devices and licences, hand out and take back equipment, and manage people and groups.

Key `glpi`, declarative module, version 1.5.0, published by incentru. Capabilities: test.

**Setup**

1. As an administrator, open Setup → General → API, turn on Enable Legacy REST API, leave Enable login with external token on, and save.
2. On the same page, add an API client: type incentru as the name, make it active, enter the address of the computer incentru runs on as the start and the end of the IPv4 range, and save.
3. Choose the account incentru works as. The Technician profile is enough for devices, tickets, licences and people; warranties also need a profile that reads financial information, such as Admin.
4. Sign in as that account, click its name at the top right, choose My settings, tick Regenerate under API token and save.
5. Copy the API token and paste it here with the address of your GLPI.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open GLPI at. |
| `user_token` (API token) | string | required, secret | The API token of a GLPI account. incentru does only what the profile of that account allows. |
| `app_token` (App token) | string | secret, advanced | Needed only when the API client in GLPI has an application token. Leave it empty otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_followup` (Add a follow-up) | changes | Writes a follow-up on a ticket. The people on the ticket see it, and GLPI may email it to them, unless it is private. |
| `add_to_group` (Add a person to a group) | changes | Puts a person in a group. |
| `assign_ticket` (Assign a ticket) | changes | Assigns a ticket to a person, beside anyone who already works on it. GLPI then shows it as assigned. |
| `close_ticket` (Close a ticket) | changes | Closes a ticket. Closed tickets are kept, and can be reopened. |
| `create_person` (Create a person) | changes | Creates an account in GLPI. Without a password the person signs in only through the directory or single sign-on your GLPI uses. |
| `create_ticket` (Create a ticket) | changes | Creates a ticket for a person, and can assign it. GLPI may email the people on it, when notifications are on. |
| `delete_followup` (Delete a follow-up) | changes | Deletes a follow-up from its ticket for good. |
| `delete_person` (Move a person to the trash) | changes | Moves an account to the trash of GLPI, where it can be restored. To keep the account and stop them from signing in, turn it off instead. |
| `delete_ticket` (Move a ticket to the trash) | changes | Moves a ticket to the trash of GLPI, where it can be restored. |
| `find_person` (Find a person) | reads | Finds a person by login, email address or number, with their groups. Says not found when nobody, or more than one person, matches, and whether the login or address belongs to an account in the trash. |
| `get_device` (Look at a device) | reads | Shows one device: who has it, its status and place, and when it was bought and its warranty began, when the account may read that. |
| `get_followup` (Read a follow-up) | reads | Shows one follow-up of a ticket: the ticket it is on and its text. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a person is in a group, whether they manage it, and the names of both. |
| `get_ticket` (Read a ticket) | reads | Shows one ticket: its text, who asked, who works on it, its follow-ups in order and its solutions. Times are the server's local time. |
| `give_device` (Give a device to a person) | changes | Records that a person has a device, and can set its status. A device someone else has must be taken back first. For status only, use "Change a device's status". |
| `hand_over_tickets` (Hand over tickets) | changes | Moves tickets from one technician to another: those given, or up to 200 open ones. Other people on them stay. |
| `list_device_states` (List device statuses) | reads | Lists the statuses a device can have, such as In use or In stock. |
| `list_devices` (List devices) | reads | Lists computers, monitors, printers, phones and other devices, filtered as asked. Gives the model only when one kind is asked for. Times are server local. |
| `list_groups` (List groups) | reads | Lists the groups of people. |
| `list_licences` (List licences) | reads | Lists the software licences with their seats, how many are used and when each expires. For an unlimited one, seats and free seats are empty. |
| `list_people` (List people) | reads | Lists the people in GLPI with their groups, profiles and last sign-in. Times are the server's local time. |
| `list_tickets` (List tickets) | reads | Lists tickets, last changed first, filtered by status, people, group, idle days, dates or words. Times are server local. |
| `remove_from_group` (Remove a person from a group) | changes | Takes a person out of a group. |
| `reopen_ticket` (Reopen a ticket) | changes | Opens a solved or closed ticket again: as assigned when somebody works on it, or else as new. |
| `set_device_status` (Change a device's status) | changes | Gives a device another status, or none. Who has the device stays as it is. |
| `solve_ticket` (Solve a ticket) | changes | Writes a solution on a ticket and marks it solved. The requester sees it, and GLPI may email them. |
| `take_back_device` (Take back a device) | changes | Records that nobody has a device any more, and can set its status. For the status of a device nobody has, use "Change a device's status". |
| `ticket_counts` (Count tickets) | reads | Counts the tickets opened and the tickets solved in a period, and the tickets open and taken by nobody now. |
| `turn_off_person` (Turn an account off) | changes | Stops a person from signing in to GLPI. Their tickets and devices stay as they are. |
| `turn_on_person` (Turn an account on) | changes | Lets a person sign in to GLPI again. |
| `unassign_ticket` (Take a person off a ticket) | changes | Takes a person off the technicians of a ticket. The ticket is new again when nobody is left on it. |
| `warranties_ending` (Find warranties that end soon) | reads | Lists devices whose warranty ends by a day, soonest first, at most 500 of each kind. With no first day, ended ones are included too. |

**Privacy defaults** on this connector's connections

- personal: `assigned_to`, `assignee`, `author`, `device`, `email`, `last_sign_in`, `name`, `person`, `requester`
- identifier: `already_theirs`, `assignee_ids`, `device_id`, `followup_id`, `group_id`, `inventory_number`, `licence_id`, `link`, `login`, `person_id`, `person_ids`, `requester_ids`, `serial`, `ticket_id`, `ticket_ids`
- text: `comment`, `description`, `subject`, `text`
- organisational: `active`, `admin`, `bought`, `can_change`, `category`, `changed`, `closed`, `count`, `created`, `date`, `deleted`, `due`, `expires`, `found`, `free`, `group`, `groups`, `in_trash`, `licence`, `location`, `manager`, `manufacturer`, `matches`, `member`, `model`, `more`, `next_offset`, `open_now`, `open`, `opened`, `previous_status_id`, `priority`, `private`, `profiles`, `seats`, `software`, `solved`, `status_id`, `status`, `statuses`, `total`, `type`, `unassigned_now`, `updated`, `used`, `warranty_ends`, `warranty_from`, `warranty_months`, `was_delegate`, `was_manager`
- holds text people outside an AI session can write
- privacy control **Ticket text** (`ticket_text`): sets `subject`, `description`, `text` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- GLPI 12.0.3, live
- GLPI 11.0.14, live
- GLPI API Legacy REST API (apirest.php), with fixtures, not live

The compatibility report of each release lists the results with their dates.
