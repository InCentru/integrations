# Confluence

Search your Confluence pages and read any page as plain text.

<!-- generated below: do not edit -->

<a id="confluence"></a>

## Reference

Search your Confluence pages and read any page as plain text.

Key `confluence`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Use an account for incentru that can view the spaces whose pages it should read.
2. On Confluence Cloud, open https://id.atlassian.com/manage-profile/security/api-tokens, click Create API token, type incentru as the name and click Create. Copy the token and paste it here with the account email.
3. On Confluence Data Center, open your profile picture → Settings → Personal Access Tokens, click Create token, type incentru as the name and click Create. Copy the token and paste it as the personal access token.
4. Give the address of your site. On Confluence Cloud it ends in /wiki, like https://example.atlassian.net/wiki.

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
| `get_article` (Read a page) | reads | Reads one page as plain text, in parts when it is long. |
| `list_pages` (List pages) | reads | Lists the pages of the site, a batch at a time, with their titles, spaces, dates and addresses. Use next_cursor to ask for the next batch. |
| `search_articles` (Search pages) | reads | Finds pages whose text contains the query, optionally in one space. Returns titles, addresses and ids. |

**Privacy defaults** on this connector's connections

- identifier: `article_id`, `space`
- text: `article_text`, `article_title`, `article_url`
- organisational: `more_parts`, `next_cursor`, `part`
- holds text people outside an AI session can write
- privacy control **Page text** (`pages`): sets `article_title`, `article_text`, `article_url` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Confluence API REST v1 and v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
