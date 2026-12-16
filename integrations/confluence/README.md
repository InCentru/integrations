# Confluence

Search your Confluence pages and read any page as plain text.

<!-- generated below: do not edit -->

<a id="confluence"></a>

## Reference

Search and read your Confluence pages, find the ones nobody has changed in a long time, archive them, and see or limit who can open a page.

Key `confluence`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. Use an account for incentru that can view the spaces whose pages it should read.
2. To limit who can open a page or archive pages, which works on Confluence Cloud only, the account must be able to edit those pages and needs the Archive permission in their space.
3. On Confluence Cloud, open https://id.atlassian.com/manage-profile/security/api-tokens, click Create API token, type incentru as the name and click Create. Copy the token and paste it here with the account email.
4. On Confluence Data Center, open your profile picture → Settings → Personal Access Tokens, click Create token, type incentru as the name and click Create. Copy the token and paste it as the personal access token.
5. Give the address of your site. On Confluence Cloud it ends in /wiki, like https://example.atlassian.net/wiki.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address of your Confluence site. On Confluence Cloud it is the address you open it at plus /wiki. |
| `email` (Account email) | string |  | The email address of the Atlassian account the API token belongs to. For Confluence Cloud only. |
| `api_token` (API token) | string | secret | An API token of that account. For Confluence Cloud only. You can revoke it at any time on the same page. |
| `token` (Personal access token) | string | secret | A personal access token of the account incentru acts as. For Confluence Data Center only; when you give one, the email and API token are not used. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | The PEM certificate of the authority that signed the server certificate, when it is not a public one. |

**Actions**

| Action | | What it does |
|---|---|---|
| `archive_pages` (Archive pages) | changes | Starts archiving up to 100 pages. Archived pages leave the page tree and the normal search, and can be restored. Archiving is not part of the Free plan, more than one page at a time needs the Premium plan, and only one archive job can run at a time. If one of the pages is already archived, none is. This only starts the job: get_archive_task, with the task_id returned, says when it is done. Confluence Cloud only. |
| `find_person` (Find a person) | reads | Finds people of the site by their name, guests included, and gives their account id, which restrict_page needs. It lists at most 25; more says there are others, so give a longer name. The email is often empty, because each person decides whether it is shown. Confluence Cloud only. |
| `get_archive_task` (Check an archive job) | reads | Says how far a job started by archive_pages is, whether it is finished, whether it succeeded and which errors it met. Confluence Cloud only. |
| `get_article` (Read a page) | reads | Reads one page as plain text, in parts when it is long. |
| `get_page_access` (Show who can open a page) | reads | Shows whether a page is restricted and, if so, the people and groups allowed to view or edit it. restricted is none, edit (anyone who can see the space can view it, only those listed can edit it) or view (only those listed can open it). A page that is not restricted can still list people and groups, which then makes no difference. This covers the page's own restriction: a page that is not restricted itself can still be closed by one of the pages above it. Confluence Cloud only. |
| `list_pages` (List pages) | reads | Lists the pages of the site, a batch at a time, with their titles, spaces, dates and addresses. Use next_cursor to ask for the next batch. |
| `list_spaces` (List spaces) | reads | Lists the spaces the account can see, with their key, name and type, a batch at a time. A person's own space has the type personal and is usually named after them. |
| `restrict_page` (Restrict a page) | changes | Limits a page to the people and groups given: with restrict set to view only they can open it, with edit everyone who can see the space can still read it but only they can change it. Those listed can view and edit it, and the account incentru uses always keeps access. It works only on a page that is not restricted yet, so it never replaces an existing list; get_page_access shows the state. Pages below a page restricted for viewing are closed too. Confluence Cloud only. |
| `search_articles` (Search pages) | reads | Finds pages whose text contains the query, optionally in one space. Returns titles, addresses and ids. |
| `stale_pages` (Find pages nobody has changed) | reads | Lists the pages last changed more than a number of days ago, the oldest first, with who changed them last. It only knows when a page was changed, not whether people still read it. |
| `unrestrict_page` (Remove a page's restriction) | changes | Opens a page to everyone who can see its space, with the space's own rules for who can edit. get_page_access shows who had access before. A page above it that is restricted for viewing still keeps it closed. Confluence Cloud only. |

**Privacy defaults** on this connector's connections

- personal: `email`, `name`, `updated_by`
- identifier: `account_id`, `article_id`, `space_url`, `space`, `task_id`
- text: `article_text`, `article_title`, `article_url`, `errors`, `space_name`
- organisational: `access`, `count`, `finished`, `group`, `groups`, `guest`, `more_parts`, `more`, `next_cursor`, `part`, `people`, `progress`, `restricted`, `started`, `status`, `successful`, `type`, `updated_at`
- holds text people outside an AI session can write
- privacy control **Page text** (`pages`): sets `article_title`, `article_text`, `article_url` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Confluence API REST v1 and v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
