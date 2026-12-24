# WordPress

Manage people, posts, pages, comments, media and plugins on your WordPress site, and check its version and health.

What it can't do: WordPress's REST API has no way to install updates, make backups or switch the active theme, so incentru can tell you the WordPress version and list plugins and themes with their versions, but you install updates, take backups and change the theme in WordPress itself.

<!-- generated below: do not edit -->

<a id="wordpress"></a>

## Reference

Manage people, posts, pages, comments, media and plugins on your WordPress site, and check its version and health.

Key `wordpress`, declarative module, version 1.12.0, published by incentru. Capabilities: test.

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
| `core_version` (Check the WordPress version) | reads | Gives the WordPress version, read from the news feed; empty if hidden (some security plugins do). Latest: wordpress.org/download/releases. |
| `create_draft` (Write a draft) | changes | Saves a new post or page as a draft, which nobody sees on the site until it is published. |
| `create_user` (Add a person) | changes | Creates an account with a role (subscriber if not given) and a first password; the person can set their own with "Lost your password?" at login. |
| `delete_comment` (Delete a comment) | changes | Moves a comment to the trash, where WordPress keeps it for 30 days, or deletes it for good. |
| `delete_media` (Delete a media file) | changes | Deletes a media file and its resized copies for good (media has no trash). Pages that still show it get a broken image or link. |
| `find_users` (Find people) | reads | Lists the people with an account on the site, newest first, by a search text or a role. |
| `get_comment` (Read a comment) | reads | Gives one comment with who wrote it and its status. |
| `get_media` (Read a media file) | reads | Gives one file of the media library with its size and the post or page it is attached to (0 when none). |
| `get_post` (Read a post or page) | reads | Gives one post or page with its full text. |
| `get_user` (Look up a person) | reads | Gives one person's account: username, name, email, roles and when they signed up. |
| `list_comments` (List comments) | reads | Lists comments, newest first: those waiting for approval unless another status is asked for. |
| `list_media` (List media files) | reads | Lists media files, newest first, with size (empty if uploaded before WordPress 6.0) and attached post (0 if none). Unattached does not prove a file is unused. |
| `list_plugins` (List plugins) | reads | Lists the installed plugins with their versions, whether each is turned on, and the WordPress and PHP versions each needs. |
| `list_posts` (List posts or pages) | reads | Lists posts or pages, newest first, by status or a search text. |
| `list_themes` (List themes) | reads | Lists the installed themes with their versions, which one is in use, and the WordPress and PHP versions each needs. |
| `remove_user` (Remove a person) | changes | Deletes a person's account. Their posts and pages go to another person or are deleted too; one of the two must be chosen. |
| `reset_password` (Set a new password) | changes | Gives a person's account a new password. Their old password stops working; application passwords keep working. |
| `schedule_post` (Schedule a post or page) | changes | Sets a post or page to go live at a date and time (site's time zone). A published one goes offline until then; a past date publishes it now. |
| `set_plugin_status` (Turn a plugin on or off) | changes | Turns an installed plugin on (active) or off (inactive). Turning one off keeps its settings. |
| `set_roles` (Set someone's roles) | changes | Gives a person exactly these roles, in place of the ones they have. An empty list leaves them with no role, so they can only sign in. |
| `site_activity` (Count posts and comments) | reads | Counts the posts published and the approved comments written in a period, by the site's time. |
| `site_health` (Check the site's health) | reads | Runs WordPress's site health checks (updates, HTTPS, reaching WordPress.org, page cache and more) and rates each good, recommended or critical. |
| `spam_comment` (Mark a comment as spam) | changes | Marks a comment as spam, which takes it off the site and helps spot similar ones. |
| `update_post` (Change a post or page) | changes | Changes the title, text, summary or status of a post or page; what is not given stays as it is. Status publish puts it on the site. |

**Privacy defaults** on this connector's connections

- personal: `author_email`, `author_ip`, `author_name`, `email`, `name`
- identifier: `added_by`, `reassigned_to`, `user_id`, `username`
- text: `comment_text`, `content`, `excerpt`, `note`, `title`
- organisational: `attached_to`, `changed`, `comment_id`, `comments`, `count`, `created`, `critical`, `date_gmt`, `date`, `deleted`, `file_url`, `found`, `good`, `label`, `link`, `made_by`, `media_id`, `mime_type`, `modified_gmt`, `modified`, `more`, `next_page`, `ok`, `permanently`, `plugin_title`, `plugin`, `post_id`, `posts`, `previous_roles`, `recommended`, `registered`, `removed`, `requires_php`, `requires_wp`, `roles`, `scheduled`, `size_mb`, `status`, `test`, `theme_title`, `theme`, `type`, `updated`, `version`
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
