# Dropbox

See and manage a Dropbox Business team: its members, their storage and shared links, suspend or remove people, and remove shared links.

<!-- generated below: do not edit -->

<a id="dropbox"></a>

## Reference

See and manage a Dropbox Business team: its members, their storage and shared links, suspend or remove people, and remove shared links.

Key `dropbox`, declarative module, version 1.1.0, published by incentru. Capabilities: test.

**Setup**

1. You need to be an admin of a Dropbox Business team. Sign in at dropbox.com/developers/apps with your admin account.
2. Click Create app. Choose Scoped access, then Full Dropbox, give the app a name such as Example Org incentru, and click Create app.
3. On the Permissions tab, tick team_info.read, members.read, members.write, members.delete, team_data.member, sharing.read, sharing.write, files.metadata.read and account_info.read, then click Submit.
4. On the Settings tab, under Redirect URIs, add http://localhost:7437/signed-in and click Add. Add http://127.0.0.1:7437/signed-in the same way, in case you open the Client at that address.
5. Copy the App key from the Settings tab and paste it here. There is no need for the App secret.
6. Open the Client at http://localhost:7437 on this computer (or at http://127.0.0.1:7437 if you added that address), then click Sign in with Dropbox and allow the app. Sign in as a team admin.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `app_key` (App key) | string | required | The App key of the Dropbox app you made for incentru. It is a short line of letters and numbers, not a password. |
| `refresh_token` (Sign-in key) | string | required, secret | Filled in for you when you click Sign in with Dropbox. You do not need to type it. |
| `api_url` (Dropbox API address) | url | advanced | Leave as it is. Dropbox always answers at this address. |
| `login_url` (Dropbox sign-in address) | url | advanced | Leave as it is. incentru gets its short-lived access keys from this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `find_files` (Find files by name) | reads | Searches a member's Dropbox for files and folders whose name contains the query, most relevant first. Gives name, path, size and when it was last changed. Recent changes can take a moment to show. |
| `get_member` (Get a team member) | reads | Shows one member of the Dropbox team: status, roles, admin, when they joined and the number of groups they are in. |
| `list_members` (List team members) | reads | Lists the members of the Dropbox team: email, name, status (active, invited or suspended), role and whether they are an admin. with_storage adds the space each active member uses, for up to 100 members at a time. Pages of up to 1000; pass next_cursor as cursor to continue. |
| `list_shared_links` (List shared links) | reads | Lists the shared links of one member, or of every active member (only the first max_members members of the team are read, 50 by default and at most 1000), with who made each, whether anyone with the link can open it (public) or only the team, and when it expires. incomplete lists members who have more links than one page shows; give such a member to see the rest with the cursor. |
| `member_storage` (Show a member's storage) | reads | Shows how much space one member uses, the limit the team set for them (0 means none) and the team's total use. |
| `remove_member` (Remove a team member) | changes | Removes a member from the Dropbox team and frees their licence. Either give transfer_to, a colleague who receives the member's files, or keep_account true, which turns them into a free Basic account that keeps their files (Dropbox does not allow both). With neither, the files stay in the removed account, which an admin can still transfer or recover for a limited time. Always waits for the owner's approval. |
| `remove_shared_link` (Remove a shared link) | changes | Removes a member's shared link, so the address stops working for everyone who has it. The file or folder itself stays where it is. list_shared_links gives the address. Always waits for the owner's approval. |
| `suspend_member` (Suspend a team member) | changes | Suspends a member: they can no longer sign in to Dropbox and their files stay in their account. Pass wipe_devices true to also delete the Dropbox files from their linked computers and phones the next time those connect. |
| `team_storage` (Show the team's storage) | reads | Shows how much of the team's Dropbox space is used and how much the plan allows, and how many licences are used. |
| `unsuspend_member` (Unsuspend a team member) | changes | Lets a suspended member sign in to Dropbox again. Files that were deleted from their devices when they were suspended are synced back. |

**Privacy defaults** on this connector's connections

- personal: `email`, `files_to`, `incomplete`, `member_email`, `member`, `name`
- identifier: `id`, `job_id`, `member_id`, `next_cursor`, `url`
- text: `file_name`, `path`
- organisational: `admin`, `can_remove`, `count`, `created`, `expires`, `finished`, `free_bytes`, `groups`, `invited`, `joined`, `kept_as_basic`, `kind`, `licences_used`, `licences`, `limit_bytes`, `limit_type`, `members`, `modified`, `more`, `percent_used`, `quota_bytes`, `removed`, `roles`, `size`, `status`, `suspended_on`, `suspended`, `team_quota_bytes`, `team_used_bytes`, `team`, `used_bytes`, `visibility`
- holds text people outside an AI session can write
- recommended preset for new connections: `hide-people`

## Tested with

- Dropbox API HTTP v2, with fixtures, not live

The compatibility report of each release lists the results with their dates.
