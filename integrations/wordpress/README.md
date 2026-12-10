# WordPress

Manage people, posts, pages and comments on your WordPress site, see its plugins and themes, and check its health.

<!-- generated below: do not edit -->

<a id="wordpress"></a>

## Reference

Manage people, posts, pages and comments on your WordPress site, see its plugins and themes, and check its health.

Key `wordpress`, declarative module, version 1.2.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to WordPress as an administrator.
2. Open Settings → Permalinks and choose any setting except Plain, then click Save Changes.
3. Open Users → Profile, scroll to Application Passwords, type incentru as the name and click Add Application Password.
4. Copy the password WordPress shows: it is shown only once. Paste it here with your username and your site's address.
5. Your site must use an address that starts with https:// for WordPress to offer application passwords.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address of your site, as visitors see it. |
| `username` (WordPress username) | string | required | The username you sign in to WordPress with. The account must be an administrator. |
| `app_password` (Application password) | string | required, secret | A password WordPress makes for incentru, separate from the one you sign in with. You can take it back at any time on the same page. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the site's certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (Certificate authority) | text | advanced | A PEM certificate authority to trust, for a site whose certificate a private authority signed. Empty uses the usual authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `approve_comment` (Approve a comment) | changes | Approves a comment, so it shows on the site. |
| `change_role` (Change someone's role) | changes | Gives a person a new role, which replaces the one they have: administrator, editor, author, contributor or subscriber. |
| `create_draft` (Write a draft) | changes | Saves a new post or page as a draft, which nobody sees on the site until it is published. |
| `create_user` (Add a person) | changes | Creates an account with a role (subscriber when not given). WordPress needs a first password; the person can choose their own with "Lost your password?" on the login page. |
| `delete_comment` (Delete a comment) | changes | Moves a comment to the trash, where WordPress keeps it for 30 days; permanently true deletes it for good. |
| `find_users` (Find people) | reads | Lists the people with an account on the site, newest first, by a search text or a role. |
| `get_comment` (Read a comment) | reads | Gives one comment with who wrote it and its status. |
| `get_post` (Read a post or page) | reads | Gives one post or page with its full text. |
| `get_user` (Look up a person) | reads | Gives one person's account: username, name, email, roles and when they signed up. |
| `list_comments` (List comments) | reads | Lists comments, newest first: those waiting for approval unless another status is asked for. |
| `list_plugins` (List plugins) | reads | Lists the installed plugins with their versions, whether each is turned on, and the WordPress and PHP versions each needs. |
| `list_posts` (List posts or pages) | reads | Lists posts or pages, newest first, by status or a search text. |
| `list_themes` (List themes) | reads | Lists the installed themes with their versions, which one is in use, and the WordPress and PHP versions each needs. |
| `remove_user` (Remove a person) | changes | Deletes a person's account. Their posts and pages go to another person (reassign_to), or are deleted with the account when delete_their_content is true; one of the two is needed. |
| `reset_password` (Set a new password) | changes | Gives a person's account a new password. Their old password stops working; application passwords keep working. |
| `site_health` (Check the site's health) | reads | Runs WordPress's site health checks (automatic updates, HTTPS, reaching WordPress.org, page cache and more) and gives each result: good, recommended or critical. |
| `spam_comment` (Mark a comment as spam) | changes | Marks a comment as spam, which takes it off the site and helps spot similar ones. |
| `update_post` (Change a post or page) | changes | Changes the title, text, summary or status of a post or page; what is not given stays as it is. Status publish puts it on the site. |

**Privacy defaults** on this connector's connections

- personal: `author_email`, `author_ip`, `author_name`, `email`, `name`
- identifier: `reassigned_to`, `user_id`, `username`
- text: `comment_text`, `content`, `excerpt`, `title`
- organisational: `changed`, `comment_id`, `count`, `created`, `critical`, `date`, `deleted`, `found`, `good`, `label`, `link`, `made_by`, `modified`, `more`, `ok`, `permanently`, `plugin_title`, `plugin`, `post_id`, `recommended`, `registered`, `removed`, `requires_php`, `requires_wp`, `roles`, `status`, `test`, `theme_title`, `theme`, `type`, `updated`, `version`
- `author_email` hides behind a `email` placeholder
- `author_ip` hides behind a `value` placeholder
- `author_name` hides behind a `name` placeholder
- `email` hides behind a `email` placeholder
- `name` hides behind a `name` placeholder
- holds text people outside an AI session can write
- privacy control **Posts and pages** (`posts`): sets `title`, `content`, `excerpt` to one of standin, record, real; recommended: real
- privacy control **Comments** (`comments`): sets `comment_text` to one of standin, summary, record, real; recommended: record
- privacy control **Sign-ups** (`signups`): sets `username`, `email` to one of standin, hints, real
- recommended preset for new connections: `hide-people`

## Tested with

- WordPress 7.2.0, live
- WordPress 7.1.5, live
- WordPress API WordPress REST API v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
