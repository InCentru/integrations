# Changelog

## 1.8.0

- Start from a script recognises an old script that works with Xero.
- Needs incentru 0.5.0 or later.

## 1.7.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.6.1

- Adding up invoices works with 1,000 invoices. It failed with "cost limit exceeded" from a few hundred.
- Invoices are read in an order without ties, so none is missed or counted twice between pages. An overdue invoice that Xero gives on two pages is counted once.

## 1.6.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.5.0

- Contacts are marked as people outside your organisation, so they are not counted among those who have access.
- Needs an incentru release that reads declarative language 12.

## 1.4.1

- Change a contact's details: tick the details to empty instead of writing their codes.

## 1.4.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the contact or the invoice in a form from a list instead of typing its id.

## 1.3.0

- All eight tasks now run without an AI tool: overdue invoices, invoices and bills due this week, send an invoice reminder, what a customer owes, change a contact's email address, add a note to an invoice, and add a contact. Each change is shown first; a changed email address and a new contact can be undone.
- The reports have a section for Xero: invoices made in the period, how much of them is paid, what is overdue now, and the overdue invoices.
- "Change a contact" can empty the email address or the phone number.
- New action: add up the invoices of a period, per currency.

## 1.2.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.1.0

- Watches for routines: sales invoices past their due date, and bills due within 7 days or overdue.

## 1.0.0

- Lists the sales invoices coming due and those overdue, and the bills to pay, with the amount due on each.
- Finds invoices and bills, and shows one with its lines and payments.
- Emails an invoice to the customer, such as a payment reminder, always after your approval in the incentru Client.
- Adds a note to an invoice's history.
- Finds contacts, shows what one owes you and what you owe them, and adds, changes and archives contacts.
- Connects by signing in with Xero through an app you make for incentru in Xero's developer portal. A connection unused for 60 days must sign in again.
- incentru can list your Xero contacts, invoices and bills on this computer, so you can find them and see what changed.
