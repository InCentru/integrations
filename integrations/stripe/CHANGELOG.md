# Changelog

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
