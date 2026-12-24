# Airtable

Import rows from a spreadsheet, find, add and change records, comment on them, and see who can open your Airtable bases.

## How to connect

Airtable gives you a personal access token, which you make once at [airtable.com/create/tokens](https://airtable.com/create/tokens). The link next to Token opens that page with the scopes filled in; the setup steps list them in case one is missing. Add the bases incentru may use, and choose how long the token works.

incentru sees only those bases, and there only what the token's owner may do. What it does shows under their name.

## Good to know

- Give a table by its link, copied from the browser, or as Base / Table.
- Airtable limits how many calls a workspace may make: 1,000 a month on the Free plan. Reading 100 records is one call, and so is adding 10. Finding the table first takes one or two more.
- Tables to show in Find is empty at first, because incentru refreshes that list in the background. Each table named there uses about 9,000 calls a month, and about 700 more for each further 100 records it holds. Finding, adding and importing work without it; the watch and the part in reports need it.
- An import takes up to 500 rows, 50 columns and 10,000 cells. It checks every cell first and adds nothing when one is wrong. If Airtable refuses some rows after that, or gives no answer, the result names them.
- With a unique column, a row is left out when its value is in the table already, or further up in the pasted rows.
- Values are written the way the column expects: a choice must exist already, a percentage needs its sign (12.5%), and a day is 2026-12-31 or in the order the column itself shows. A number with a point before three digits, such as 1.234, is refused in a column with fewer than three decimals, because it could mean one thousand.
- A time is read in the column's own time zone when it has one, otherwise as UTC. To be sure, add the offset: 2026-12-31 14:30+02:00.
- A table's link often holds a view too. The view is not used: a search looks at the whole table, unless you name a view.
- Files, formulas and other columns Airtable works out can be read but not written. Only the names of files are read.
- Deleted records stay in the base's trash for seven days, and can be restored only there.
- Airtable gives the same answer for something that doesn't exist and something the token may not use.
- People who can open a base through a group are counted as groups, not listed one by one.

## Live tests

The live scenarios have not been run against Airtable: the fixtures follow its documentation. To run them, make a test table with these columns: Name (text), Email (email), Status (single select with Lead and Customer), Tags (multiple select with Web and Q1), Size (number with one decimal), Active (checkbox), Since (date) and Notes (long text). The scenarios add records and delete them. Put these in a file:

```
AIRTABLE_TOKEN=...
AIRTABLE_TABLE=the link of the test table
```

Then run:

```
incentru connector test --live --env-file <file> integrations/airtable
```

<!-- generated below: do not edit -->

<a id="airtable"></a>

## Reference

Import rows from a spreadsheet, find, add and change records, comment on them, and see who can open your Airtable bases.

Key `airtable`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Open the link next to Token, or go to https://airtable.com/create/tokens and click Create token. Type incentru as the name.
2. Under Scopes, check that these are there, and add those that are missing: data.records:read, data.records:write, data.recordComments:read, data.recordComments:write, schema.bases:read, user.email:read. To only read, leave out the two that end in write.
3. Under Access, add the bases incentru may use. A token without a base sees nothing.
4. Choose when it expires. Airtable proposes 30 days; choose a longer time and note the day it ends.
5. Click Create token and copy it straight away, because Airtable shows it only once. Paste it here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Token) | string | required, secret | A personal access token. It reaches only the bases you add to it, and there only what you may do yourself. |
| `tables` (Tables to show in Find) | list |  | The links of tables, copied from the browser. incentru then lists their records in Find, in reports and in checks. Each table uses about 9,000 calls a month, and about 700 more for each further 100 records it holds. Airtable's Free plan has 1,000 for a whole workspace, so leave this empty on the Free plan. |
| `api_url` (Airtable API address) | url | advanced | Leave as it is. Airtable always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_comment` (Comment on a record) | changes | Writes a comment. To name somebody, write @[their email address], and Airtable tells them. |
| `add_record` (Add a record) | changes | Adds a record to a table. Each value is checked against its column first. |
| `check_rows` (Check rows before importing) | reads | Reads rows pasted from a spreadsheet, compares them with the columns of a table, and says row by row what is wrong. Changes nothing. |
| `count_records` (Count new records) | reads | Counts the records added in a period to each of the tables to show in Find. |
| `delete_comment` (Delete a comment) | changes | Deletes a comment the owner of the token wrote, for good. |
| `delete_records` (Delete records) | changes | Deletes records of one table. Airtable keeps them in the base's trash for seven days; they can be restored only there. |
| `find_records` (Find records) | reads | Finds records of a table by words, by the value of a column, by a view, or by when they changed. Each 100 records are one call; Airtable's Free plan has 1,000 calls a month. |
| `get_base` (Read a base) | reads | Reads the tables of a base, with the columns of each, what they hold and their choices. |
| `get_record` (Read a record) | reads | Reads every filled column of a record. |
| `get_table` (Read the columns of a table) | reads | Reads the columns of a table, what each holds and its choices. |
| `import_rows` (Import rows) | changes | Adds up to 500 rows pasted from a spreadsheet to a table. It checks every cell first and adds nothing when one is wrong. Rows whose value in the unique column is in the table already, or further up in the pasted rows, are left out. |
| `list_bases` (List bases) | reads | Lists the bases the token may use, with what it may do in each. |
| `list_comments` (List comments) | reads | Lists the comments on a record, the last first. |
| `list_people` (List people) | reads | Lists who can open a base, with what each may do. Without a base, those of the tables to show in Find. People in groups are not listed one by one. |
| `named_records` (Read the tables named in the connection) | reads | Reads the records of the tables to show in Find, 100 at a time, with their first column only. |
| `put_back_values` (Put values back) | changes | Gives a record the values it had before a change. |
| `update_record` (Change a record) | changes | Changes some columns of a record; the others stay. Each value is checked against its column first. |

**Privacy defaults** on this connector's connections

- personal: `email`, `people`, `person`, `phone`
- identifier: `base_id`, `base_link`, `comment_id`, `link`, `linked`, `record_id`, `record_ids`, `record_link`, `table_id`, `table_link`, `user_id`
- text: `comment`, `previous`, `text`, `title`, `value`
- organisational: `access`, `added`, `admin`, `base`, `bases`, `by_table`, `can_change`, `cells`, `changed`, `choice`, `choices`, `column`, `columns`, `comments`, `count`, `created`, `date`, `deleted`, `empty_columns`, `failed`, `files`, `groups`, `more`, `next`, `number`, `problem`, `problems`, `ready`, `records`, `row`, `rows`, `skipped`, `table`, `tables`, `type`, `views`, `yes`
- holds text people outside an AI session can write
- privacy control **What people type** (`text`): sets `text`, `title`, `comment`, `value`, `previous` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Airtable API v0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
