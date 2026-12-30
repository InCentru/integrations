# Changelog

## 1.10.0

- Start from a script recognises an old script that works with Cloudflare.
- Needs incentru 0.5.0 or later.

## 1.9.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.8.0

- The list of DNS records says when there are more records or domains than it read, and what it leaves out is not noted as removed.

## 1.7.0

- Undoing a new DNS record now deletes it, and undoing a deleted one adds it again with the same values, but with a new id and without its tags.
- SRV, CAA and other records made of several parts can't be added again by an undo: add them again in Cloudflare.
- Needs an incentru release that reads declarative language 9.

## 1.6.0

- The link opens Cloudflare's token page with the name and the six permissions filled in.
- The connection check names the missing permission for DNS records, certificates and the security level, and says when the token sees no domain.
- Shorter setup steps, which say what each permission is for.

## 1.5.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the domain or the DNS record in a form from a list instead of typing it.

## 1.4.0

- Every task now runs without an AI tool, including: clear the cached copy of pages, see what the firewall stopped today and turn on Under Attack mode.
- Setting the security level can be undone: it goes back to the level from before.

## 1.3.0

- Point a name at a server as a task with steps: pick the domain, the record type, the name, where it points and, for a mail server, its priority, see the records the domain already has with that name, then add the record.
- The tasks that list a domain's records, the records that are not proxied, the certificates and the domains now run as steps and show their lists.
- A Domains section for the report: how many domains there are and which are not active, and the certificates that expire within 30 days of the end of the report's period.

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
