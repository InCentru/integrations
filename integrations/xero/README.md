# Xero

Keep on top of your Xero invoices and bills: what is due and overdue, reminders, notes, and your contacts.

## How to connect

Xero is connected by signing in with an app you make yourself, so no one else's app holds access to your books. In developer.xero.com open My Apps → New app, choose the "Mobile or desktop app" type (it has no client secret), set the redirect URI to exactly `http://localhost:7437/signed-in`, and copy the Client id here. Then open the incentru Client at http://localhost:7437 (not 127.0.0.1, which Xero refuses) and click Sign in with Xero.

If you can reach more than one Xero organisation, fill in the Organisation ID; the connection test lists the organisations you can reach and their IDs. incentru keeps the sign-in fresh by itself, but a connection that is not used for 60 days has to sign in again.

Emailing an invoice always waits for your approval and can't be taken back.

## Live tests

The live scenarios run against Xero's Demo Company, which every Xero developer account has; Xero resets it every 28 days, and after a reset you sign in again. They add a contact named after the run, change it and archive it, and add a note to the history of one demo invoice. They never email an invoice.

The live runner can't sign in for you, so get a refresh token by hand with the app made above. Make a code verifier and its challenge:

```
VERIFIER=$(openssl rand -base64 48 | tr -d '=+/\n' | cut -c1-64)
CHALLENGE=$(printf %s "$VERIFIER" | openssl dgst -sha256 -binary | openssl base64 -A | tr '+/' '-_' | tr -d '=')
```

Open this address in a browser, choose the Demo Company and allow access:

```
https://login.xero.com/identity/connect/authorize?response_type=code&client_id=<client id>&redirect_uri=http://localhost:7437/signed-in&scope=offline_access%20accounting.invoices%20accounting.contacts%20accounting.settings.read&state=test&code_challenge=<challenge>&code_challenge_method=S256
```

Xero sends the browser to `http://localhost:7437/signed-in?code=...`. Copy the code from the address bar and trade it for tokens within five minutes:

```
curl https://identity.xero.com/connect/token -d grant_type=authorization_code -d client_id=<client id> \
  -d code=<code> -d redirect_uri=http://localhost:7437/signed-in -d code_verifier="$VERIFIER"
```

Put the client id and the `refresh_token` from the answer in a file:

```
XERO_CLIENT_ID=...
XERO_REFRESH_TOKEN=...
```

Then run:

```
incentru connector test --live --env-file <file> integrations/xero
```

Xero gives a new refresh token each time one is used, so get a new one this way before each run.

<!-- generated below: do not edit -->

<a id="xero"></a>

## Reference

Keep on top of your Xero invoices and bills: what is due and overdue, reminders, notes, and your contacts.

Key `xero`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in at developer.xero.com with your Xero login and open My Apps.
2. Click New app. Type a name such as Example Org incentru, and choose Mobile or desktop app as the integration type.
3. As the redirect URI, type exactly http://localhost:7437/signed-in (Xero does not accept 127.0.0.1). Type any address of yours as the company URL, tick the terms and click Create app.
4. On the app's Configuration page, copy the Client id and paste it here. There is no client secret to copy.
5. Open the Client at http://localhost:7437 on this computer, not at 127.0.0.1, then click Sign in with Xero, choose your organisation and click Allow access.
6. Testing the connection shows the organisation's ID. Paste it into Organisation ID under the advanced settings, so incentru does not have to look it up each time.
7. Emailing an invoice always waits for your approval in the incentru Client.
8. A connection that is not used for 60 days must sign in again. To stop incentru, open Settings → Connected apps in Xero and disconnect the app.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `client_id` (Client id) | string | required | The Client id of the app you made for incentru in Xero's developer portal. It is a line of 32 letters and numbers, not a password. |
| `refresh_token` (Sign-in key) | string | required, secret | Filled in for you when you click Sign in with Xero. You do not need to type it. |
| `tenant_id` (Organisation ID) | string | advanced | Only when you connected more than one Xero organisation: the ID of the one to use. Testing the connection shows it. Filling it in also saves one request each time. |
| `api_url` (Xero API address) | url | advanced | Leave as it is. Xero always answers at this address. |
| `login_url` (Xero sign-in address) | url | advanced | Leave as it is. incentru gets its short-lived access keys from this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_invoice_note` (Add a note to an invoice) | changes | Adds a note to an invoice's or bill's history and notes, such as what the customer said about paying. At most 250 characters. |
| `archive_contact` (Archive a contact) | changes | Archives a contact, so it is hidden from lists and can't be used on new invoices. Xero refuses while the contact has unpaid invoices or bills. |
| `bills_to_pay` (List bills to pay) | reads | Lists bills from suppliers waiting for payment that are due within the next days (7 by default), overdue ones included, soonest first, with the amount due. Days are counted in UTC. |
| `create_contact` (Add a contact) | changes | Adds a customer or supplier contact. The name must be new in Xero. Archive the contact undoes it. |
| `email_invoice` (Email an invoice to the customer) | changes | Emails a sales invoice to its contact's email address, with Xero's invoice email template, such as a payment reminder. Only for approved, sent or paid sales invoices whose contact has an email address. Xero also emails the contact's people who are marked to be included in emails. |
| `find_contacts` (Find contacts) | reads | Finds customers and suppliers by words in their name or email address, or by exact email address, or by when they last changed. |
| `find_invoices` (Find invoices) | reads | Finds sales invoices or bills by words in their number or reference, by contact, by status, or by when they last changed, newest first. with_emails adds each contact's email address. |
| `get_contact` (Look at a contact) | reads | Shows one contact, by id or email address, with what they owe you and what you owe them: outstanding and overdue, in the organisation's currency. |
| `get_invoice` (Look at an invoice) | reads | Shows one invoice or bill, by id or number: contact and email address, dates, lines, payments, total and amount due. |
| `invoice_totals` (Add up invoices) | reads | Adds up the approved and paid sales invoices dated between two days, per currency: how many there are, what they come to, and how much of them is paid. Also what is overdue now, whatever its date. It looks at the first 1000 invoices of each; an amount with a + is at least that much. |
| `invoices_due` (List invoices coming due) | reads | Lists sales invoices waiting for payment that are due within the next days (7 by default), overdue ones included, soonest first, with the amount due. Days are counted in UTC. |
| `overdue_invoices` (List overdue invoices) | reads | Lists sales invoices waiting for payment whose due date has passed, oldest first, with the amount due. Days are counted in UTC. |
| `update_contact` (Change a contact) | changes | Changes a contact's email address or phone number. Give only what changes; clear empties a detail. |

**Privacy defaults** on this connector's connections

- personal: `contact_email`, `contact`, `email`, `first_name`, `last_name`, `name`, `phone`, `sent_to`
- identifier: `contact_id`, `invoice_id`, `organisation_id`, `url`
- text: `description`, `note`, `reference`
- organisational: `account_code`, `added`, `amount_due`, `amount_paid`, `amount`, `archived`, `base_currency`, `checks`, `contacts`, `count`, `currency`, `customer`, `date`, `demo`, `due_date`, `invoice_count`, `invoiced`, `invoices`, `key`, `lines`, `next_page`, `number`, `ok`, `organisation`, `overdue_amount`, `overdue_count`, `overdue`, `owes_you_overdue`, `owes_you`, `paid`, `payments`, `quantity`, `sent`, `status`, `supplier`, `title`, `today`, `total`, `type`, `unit_amount`, `updated`, `you_owe_overdue`, `you_owe`
- `contact` hides behind a `name` placeholder
- `contact_email` hides behind a `email` placeholder
- `email` hides behind a `email` placeholder
- `first_name` hides behind a `name` placeholder
- `last_name` hides behind a `name` placeholder
- `name` hides behind a `name` placeholder
- `phone` hides behind a `phone` placeholder
- `sent_to` hides behind a `email` placeholder
- recommended preset for new connections: `hide-people`

## Tested with

- Xero API Accounting API 2.0, with fixtures, not live

The compatibility report of each release lists the results with their dates.
