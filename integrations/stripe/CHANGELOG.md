# Changelog

## 1.9.0

- Start from a script recognises an old script that works with Stripe.
- Needs incentru 0.5.0 or later.

## 1.8.1

- Adding up payments works with 1,000 payments and 1,000 refunds in many currencies. It failed with "cost limit exceeded" from about 700.

## 1.8.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.7.0

- Customers are marked as people outside your organisation, so they are not counted among those who have access.
- Needs an incentru release that reads declarative language 12.

## 1.6.0

- The connection check names each permission the key lacks. Whether it may also write can't be checked without changing something, so the check says only what the key can see.
- A new key needs only Read for Customers. A key that has Write keeps working.

## 1.5.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the customer, the payment, the dispute or the subscription in a form from a list instead of typing its id.

## 1.4.0

- Seven tasks now run without an AI tool: failed payments, disputes that need an answer, subscriptions past due, payouts and the balance, a customer's payments, refund a payment, and cancel a subscription at the end of its period. Refunds and cancellations are shown first and wait for your OK; a cancellation can be undone.
- The reports have a section for Stripe: payments made, money received and refunded, payments that failed, and disputes waiting for an answer.
- "List payments" can also stop at a last day.
- New action: add up the payments of a period, per currency.

## 1.3.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.2.0

- Watches for routines: disputes waiting for your evidence, and payouts to your bank that failed in the last 30 days.

## 1.1.0

- Joins the "Refund an order" task: looks up the payment, then refunds the amount you give, or everything that is left, to the way the customer paid. The reason you give is kept as a note on the refund.
- Refund a payment can keep a note on the refund, such as why it was made.

## 1.0.0

- Lists payments, with what was received, refunded and is left to refund, and shows one payment with its refunds.
- Refunds a payment, in part or everything that is left, always after your approval in the incentru Client.
- Lists disputes, those that need an answer first, saves written evidence for one without submitting it, and accepts a dispute after your approval.
- Lists payouts to your bank, with why one failed, and shows the balance in each currency.
- Finds customers and shows one with their latest payments and subscriptions.
- Lists subscriptions, including those past due or set to end, cancels one at the end of its period or keeps it, and ends one at once after your approval.
- Connects with a restricted key that allows only what incentru needs.
- incentru can list your Stripe customers, payments, disputes and subscriptions on this computer, so you can find them and see what changed.
