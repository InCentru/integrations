# Trello

Find overdue and forgotten cards, add, move, assign and archive them, and manage who is on your Trello boards.

## How to connect

Trello asks for two values: the API key of a small app you make once at [trello.com/apps/admin](https://trello.com/apps/admin), and a token that lets the app act as you. Paste the key first. The link next to Token then opens Trello's own page, where you click Allow and copy the token. It works until you revoke it under Applications in your Trello account settings.

incentru sees every board that person sees, and what it does shows under their name.

## Good to know

- Trello shows nobody else's email address. People are found by their Trello username, or by their name as it shows on a board.
- A card counts as done when it is ticked as complete, or when it is on a list whose name starts with Done, Completed, Finished, Closed or Shipped, or with Gata, Terminat, Finalizat or Rezolvat.
- Archived cards are left out of lists and counts. Nothing here deletes a card for good.
- A due date without a time means noon UTC, so it is the same day nearly everywhere.
- A card moved to another board may lose the people and labels that board doesn't have. Undoing the move gives them back.
- Handing over cards leaves a card as it is when the new person is not on its board, and says which ones.
- Up to 100 boards, up to 1000 cards of each and about 8,000 cards in all are read at once. An answer says when there are more.
- What changed on a board leaves out label changes and edited comments, because Trello leaves them out.
- The private Inbox and Planner, and custom fields, aren't covered.
- Somebody new to a paid workspace may use a paid seat when you add them to a board.

## Live tests

The live scenarios have not been run against Trello: the fixtures follow its documentation. To run them, make a test board with at least one list and a red label, and put a second person on it. The scenarios add a list and cards and archive them. Put these in a file:

```
TRELLO_KEY=...
TRELLO_TOKEN=...
TRELLO_BOARD=the link of the test board
TRELLO_ME=your username
TRELLO_PERSON=the username of the second person
```

Then run:

```
incentru connector test --live --env-file <file> integrations/trello
```

<!-- generated below: do not edit -->

<a id="trello"></a>

## Reference

Find overdue and forgotten cards, add, move, assign and archive them, and manage who is on your Trello boards.

Key `trello`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to Trello as the person incentru works as. What it does shows under their name, and it sees every board they see.
2. Open https://trello.com/apps/admin, accept the agreement if Trello shows one, and click New. Choose that the app doesn't use Power-Up capabilities, type incentru as the name, choose a workspace, fill in your name and email address, and click Create.
3. Open the tab Trello Auth, click Generate a new API Key, and paste the key here.
4. Open the link next to Token, click Allow, copy the token Trello shows and paste it here. It works until you take it back.
5. To stop incentru, open your Trello account settings, find incentru under Applications and click Revoke.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `app_key` (API key) | string | required | The API key of a small app you make in Trello. It is not a secret. |
| `token` (Token) | string | required, secret | Lets incentru see and change what you see and may change in Trello. |
| `board` (Board) | string |  | The board new cards go to when none is named: its name or link. |
| `api_url` (Trello API address) | url | advanced | Leave as it is. Trello always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_checklist` (Add a checklist) | changes | Adds a checklist with its items to a card. |
| `add_comment` (Comment on a card) | changes | Writes a comment. People who follow the card are told. |
| `add_label` (Put a label on a card) | changes | Puts a label of the board on a card. |
| `add_to_board` (Add somebody to a board) | changes | Adds a person who has a Trello account to a board. In a paid workspace somebody new to it may use a paid seat. |
| `archive_cards` (Archive cards) | changes | Archives up to 50 cards. Trello keeps them, and they can be taken out again. |
| `archive_list` (Archive a list) | changes | Archives a list with the cards on it. Trello keeps them, and the list can be taken out again. |
| `assign_card` (Give a card to somebody) | changes | Puts a person on a card, next to those already on it. They must be on the board. |
| `board_changes` (See what changed on a board) | reads | Lists what people did on a board, the last first: cards added, moved, archived and commented on. Trello leaves out label changes and edited comments. |
| `cards_by_board` (Read cards board by board) | reads | Reads every card that is not archived, one board after the other, up to 1000 at a time. |
| `count_cards` (Count cards) | reads | Counts the cards added and finished in a period, and those open and overdue now, in all and by board. Finished means moved to a list named like Done. |
| `create_card` (Add a card) | changes | Adds a card to a list of a board. Undoing it archives the card. |
| `create_list` (Add a list) | changes | Adds a list at the end of a board. Undoing it archives the list. |
| `delete_checklist` (Delete a checklist) | changes | Deletes a checklist and its items for good. |
| `delete_comment` (Delete a comment) | changes | Deletes a comment for good. |
| `get_board` (Read a board) | reads | Reads a board: its lists, its labels, and the people on it with their roles. |
| `get_card` (Read a card) | reads | Reads a card: its text, people, labels, checklists, the names of its attachments, and its last 50 comments. |
| `hand_over_cards` (Hand over cards) | changes | Puts one person in place of another on up to 50 cards. A card stays as it is when the new person is not on its board, and is listed. |
| `list_boards` (List boards) | reads | Lists the open boards this account sees, with their lists and the people on each: all of them, or those of one person. |
| `list_cards` (List cards) | reads | Lists the cards on your boards that are not done, with their list, people and due time. The ones due or left alone the longest come first, unless more than 500 match. Archived cards are left out. Done means ticked as complete, or on a list named like Done. |
| `list_people` (List people) | reads | Lists the people on your boards and in your workspaces, with their boards, and who is a workspace admin. Trello shows nobody else's email address. |
| `list_workspaces` (List workspaces) | reads | Lists the workspaces of this account with how many people are in each and who the admins are. |
| `move_card` (Move a card) | changes | Moves a card to the end of another list, on the same board or on another one. On another board it may lose people and labels that board does not have. |
| `put_back_card` (Put a card back) | changes | Gives a card the title, text, due time, list, people and labels it had before a change. |
| `remove_from_board` (Take somebody off a board) | changes | Takes a person off a board. A board keeps at least one admin. |
| `remove_label` (Take a label off a card) | changes | Takes a label off a card. The board keeps the label. |
| `restore_cards` (Take cards out of the archive) | changes | Puts up to 50 archived cards back on their lists. |
| `restore_list` (Take a list out of the archive) | changes | Puts an archived list and its cards back on the board. |
| `tick_item` (Tick an item) | changes | Ticks an item of a checklist on a card. |
| `unassign_card` (Take somebody off a card) | changes | Takes a person off a card. The others stay on it. |
| `untick_item` (Untick an item) | changes | Takes the tick off an item of a checklist on a card. |
| `update_card` (Change a card) | changes | Changes the title, text or due time of a card, or ticks it as complete. What you leave out stays. |

**Privacy defaults** on this connector's connections

- personal: `admins`, `members`, `name`, `people`, `person`
- identifier: `board_id`, `board_ids`, `both_ids`, `card_id`, `card_ids`, `checklist_id`, `comment_id`, `item_id`, `label_id`, `label_ids`, `link`, `list_id`, `login`, `logins`, `person_id`, `person_ids`, `refused_ids`, `workspace_id`
- text: `attachments`, `checklist`, `comment`, `item`, `text`, `title`
- organisational: `active`, `added`, `admin`, `archived`, `board`, `boards_read`, `boards`, `by_board`, `card_archived`, `cards`, `changed`, `changes`, `checklists`, `colour`, `count`, `created`, `date`, `deleted`, `done`, `due`, `finished`, `from_list`, `from`, `items`, `label`, `labels`, `list`, `lists`, `more_comments`, `more`, `next`, `open_now`, `overdue_now`, `people_count`, `role`, `roles`, `ticked`, `unassigned_now`, `updated`, `what`, `workspace`, `workspaces`
- holds text people outside an AI session can write
- privacy control **What people type** (`text`): sets `title`, `text`, `comment`, `item` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-personal`

## Tested with

- Trello API 1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
