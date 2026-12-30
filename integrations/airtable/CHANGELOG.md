# Changelog

## 1.6.0

- Start from a script recognises an old script that works with Airtable.
- Needs incentru 0.5.0 or later.

## 1.5.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.4.0

- The records and the people are read once a day, so a table now uses about 40 calls a month instead of about 9,000.

## 1.3.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.2.0

- When a group has access to a base too, someone who isn't a creator or owner on their own no longer shows as not an administrator, because the group's members don't show.

## 1.1.0

- Every form has plain help under each input, in English and Romanian.
- Days are picked from a calendar.
- Pick the records to delete from a list instead of pasting their links.

## 1.0.0

- The first release: import rows pasted from a spreadsheet, find, read, add and change records,
  comment on them, and see the tables of a base and who can open it.
- The import checks every cell against its column before it adds anything, and leaves out rows that
  are in the table already.
- Jobs that run without an AI tool: import rows, find a record, add one, change a value, see what
  changed, comment, look at the tables of a base, and see who can open it.
- For the tables you name in the connection: their records in Find, a part in the ready-made
  reports, and a watch for new records.
