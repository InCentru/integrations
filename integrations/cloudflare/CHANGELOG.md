# Changelog

## 1.2.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.1.0

- Watches for routines: DNS records that were added, removed or changed, and certificates that run out within 14 days, which means Cloudflare could not renew them.
- List certificates goes over every domain when no domain is given, and the "Check certificates before they expire" task looks at all of them.
- Needs an incentru release that reads declarative language 7.

## 1.0.0

First release.

- Lists your domains and their status, plan and name servers, and the certificates Cloudflare issues for them.
- Lists, adds, changes and deletes DNS records, showing the old and new values first.
- Clears the cached copy of chosen pages, or the whole cache after your approval.
- Shows what the firewall did to visitors, with their addresses hidden by default, and reads and sets the security level.
- Offers ready-made requests to start from, and shows its text in Romanian when the Client is set to Romanian.
