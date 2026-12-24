# Notion

Find and read pages, add rows to databases, change values, write notes and comments, and see what changed in Notion.

## How to connect

There are two kinds of token, and either works:

- **A personal access token** is the short way. Make one at [notion.so/developers/tokens](https://www.notion.so/developers/tokens). It sees what you see, lasts at most a year, and can't list the people of the workspace. On some plans only an owner may make one.
- **An internal connection** suits a team. A workspace owner makes it at [app.notion.com/developers/connections](https://app.notion.com/developers/connections). It sees only the pages and databases shared with it under Content access, and with user information it can list people, so rows can be given to somebody by email address.

## Good to know

- Databases differ, so you name the column and the value. incentru reads the database first and refuses an unknown column, a choice that isn't there, or a number or a day it can't read. New choices are added only when you ask for it, and never to a status.
- Columns Notion works out (formulas, rollups, ids, times) and columns with files can be read but not changed. A rollup that shows a list isn't read.
- "Done" is the last group of a status column, which Notion calls Complete.
- Notion's search looks at titles only and can be a few minutes behind.
- When you ask what changed since a day, or count the pages of a period, days begin at midnight UTC.
- A cell with 25 or more people or linked pages isn't changed, because Notion shows only the first 25.
- Guests of the workspace aren't listed.

## Live tests

The live scenarios have not been run against Notion: the fixtures follow its documentation. To run them, make an internal connection with every capability, and share a test page and a test database with it. The database has these columns: Stage (status, with In progress and Done), Due (date), Estimate (number), Tags (multi-select, with Web), Approved (checkbox) and Notes (text).

The scenarios add a page and a row and move them to the trash, and write and delete a comment. Put these in a file, with the ids from the links of the page and the database:

```
NOTION_TOKEN=...
NOTION_PAGE=00000000-0000-0000-0000-000000000000
NOTION_DATABASE=00000000-0000-0000-0000-000000000000
```

Then run:

```
incentru connector test --live --env-file <file> integrations/notion
```

<!-- generated below: do not edit -->

<a id="notion"></a>

## Reference

Find and read pages, add rows to databases, change values, write notes and comments, and see what changed in Notion.

Key `notion`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. The short way: open https://www.notion.so/developers/tokens, click New token, name it incentru, choose the capability Notion API and your workspace, and click Create token. It sees every page you see.
2. Copy the token straight away, because Notion shows it only once, and paste it here. It works for a year at most, so note the day it ends.
3. The way for a team, as a workspace owner: open https://app.notion.com/developers/connections, click New connection, name it incentru, choose API token and click Create connection, then copy the token under Configuration. It doesn't end unless you choose a date.
4. For a team connection, tick these under Configuration: read, update and insert content, read and insert comments, and user information with email addresses. Only this way can incentru list the people of the workspace.
5. A team connection sees nothing until you share pages with it: under Content access, click Edit access and choose the pages and databases. The pages under them are included.
6. To stop incentru, revoke the token on the same page.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `token` (Token) | string | required, secret | A personal access token, which sees what you see, or the token of an internal connection, which sees only the pages shared with it. |
| `api_url` (Notion API address) | url | advanced | Leave as it is. Notion always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_comment` (Comment on a page) | changes | Writes a comment on a page. Who follows the page is told. |
| `add_row` (Add a row) | changes | Adds a row to a database: a title, the other columns as "Column: value", and text on its page as Markdown. |
| `append_text` (Write at the end of a page) | changes | Adds text at the end of a page, one paragraph for each line. Lines can start with #, -, 1. or - [ ] for headings, lists and boxes to tick. |
| `count_pages` (Count new pages) | reads | Counts the pages and rows created in a period, by database. Reads at most the 1000 pages changed last; more says it stopped there. |
| `create_page` (Add a page) | changes | Adds a page under another page, with its text in Markdown. Without a page to put it under, it becomes a private page, which only a personal access token can make. |
| `delete_comment` (Delete a comment) | changes | Deletes a comment this connection wrote. It can't be taken back. |
| `find` (Find pages and databases) | reads | Finds pages and databases by words in their title. Notion does not look inside the text, and new pages can take a few minutes to appear. |
| `get_database` (Look at a database) | reads | Shows the columns of a database with their type and choices, and which status choices mean done. |
| `get_page` (Read a page) | reads | Reads a page: its columns when it is a row of a database, and its text as Markdown. |
| `hand_over_row` (Give a row to somebody else) | changes | Puts one person in place of another in a people column of a row. The others in the column stay. |
| `list_comments` (List comments) | reads | Lists the open comments on a page, the oldest first. Comments on a passage inside the page are not in this list. |
| `list_databases` (List databases) | reads | Lists the databases this connection may see, with the names of their columns. |
| `list_people` (List people) | reads | Lists the members of the workspace with their email addresses. Guests are not in this list, and a personal access token can't read it. |
| `list_rows` (List rows) | reads | Lists the rows of a database, the last changed first: all, those with a value in one column, or those changed since a day. |
| `put_back_value` (Put a value back) | changes | Gives a column of a row the value it had before a change, as Change a value returned it in previous. |
| `recent_changes` (List changed pages) | reads | Lists pages and rows, the last changed first: all of them, or those changed since a day. With trash, lists those in the trash. Notion can take a few minutes to show a new change. |
| `remove_blocks` (Remove added text) | changes | Moves paragraphs of a page to the trash, by the ids Write at the end of a page returned. |
| `replace_text` (Replace a passage) | changes | Replaces one passage in the text of a page. The passage must be there exactly once, written as Read a page shows it. |
| `restore_page` (Take a page out of the trash) | changes | Puts a page or a row back from Notion's trash. |
| `rows_due` (List rows that are due) | reads | Lists the rows of a database whose date has come, or comes by a day, and whose status is not done, the oldest first. |
| `set_property` (Change a value) | changes | Changes one column of a row: a text, a number, a choice, a day, yes or no, people by email address or links to pages. An empty value clears it. |
| `trash_page` (Move a page to the trash) | changes | Moves a page, or a row of a database, to Notion's trash, from where it can be put back. |

**Privacy defaults** on this connector's connections

- personal: `email`, `emails`, `name`, `people`, `person`, `phone`
- identifier: `block_ids`, `comment_id`, `database_id`, `id`, `link`, `linked`, `page_id`, `user_id`
- text: `previous_text`, `previous`, `text`, `title`
- organisational: `added`, `by_database`, `can_change`, `cells`, `changed`, `choice`, `choices`, `column`, `columns`, `comments`, `count`, `created`, `database`, `databases`, `date_end`, `date`, `deleted`, `done`, `due`, `edited`, `files`, `found`, `in_trash`, `kind`, `more`, `next`, `number`, `open`, `pages`, `removed`, `rows`, `state`, `truncated`, `type`, `yes`
- holds text people outside an AI session can write
- privacy control **What people type** (`text`): sets `text`, `title`, `previous_text`, `previous` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Notion API 2026-03-11, with fixtures, not live

The compatibility report of each release lists the results with their dates.
