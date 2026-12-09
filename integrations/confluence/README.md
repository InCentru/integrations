# Confluence

Searches Confluence pages and reads one page as text, on Confluence Cloud or Data Center.

<!-- generated below: do not edit -->

<a id="confluence"></a>

## Reference

Searches Confluence pages and reads one page as text, on Confluence Cloud or Data Center.

Key `confluence`, declarative module, version 1.0.1, published by incentru. Capabilities: test.

**Setup**

1. Create an account for incentru that can view the spaces whose pages it should read.
2. On Confluence Cloud, make an API token for that account and give its email and the token.
3. On Data Center, make a personal access token for the account and give it as the personal access token.
4. Give the site address, including /wiki on Confluence Cloud.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address of the Confluence site. On Confluence Cloud it ends in /wiki. |
| `email` (Email) | string |  | The email address of the Atlassian account the API token belongs to. Confluence Cloud only. |
| `api_token` (API token) | string | secret | An API token of that account, made in the Atlassian account security settings. Confluence Cloud only. |
| `token` (Personal access token) | string | secret | A personal access token, made in the profile settings. Confluence Data Center only; when set, the email and API token are not used. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |
| `verify_tls` (Check the TLS certificate) | boolean | advanced | Turn off only for a test system with a self-signed certificate; on when empty. |
| `ca_cert` (CA certificate) | text | advanced | The PEM certificate of the authority that signed the server certificate, when it is not a public one. |

**Actions**

| Action | | What it does |
|---|---|---|
| `get_article` (Read a page) | reads | Reads one page as plain text, in parts when it is long. |
| `search_articles` (Search pages) | reads | Finds pages whose text contains the query, optionally in one space. Returns titles, addresses and ids. |

**Privacy defaults** on this connector's connections

- identifier: `article_id`, `space`
- text: `article_text`, `article_title`, `article_url`
- organisational: `more_parts`, `part`
- holds text people outside an AI session can write
- privacy control **Page text** (`pages`): sets `article_title`, `article_text`, `article_url` to one of standin, summary, record, real

## Tested with

- Confluence API REST v1 and v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
