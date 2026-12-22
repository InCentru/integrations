# Stripe

Look after your Stripe payments, refunds, disputes, payouts, balance, customers and subscriptions.

<!-- generated below: do not edit -->

<a id="stripe"></a>

## Reference

Look after your Stripe payments, refunds, disputes, payouts, balance, customers and subscriptions.

Key `stripe`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to the Stripe Dashboard as an administrator. To try incentru without real money first, switch to a sandbox at the top left.
2. Open Developers → API keys and click Create restricted key (on some accounts: Create secret key, then choose to set the permissions yourself).
3. Give the key a name such as incentru.
4. Set these to Write: PaymentIntents, Charges and Refunds, Disputes, Customers and Subscriptions.
5. Set these to Read: Balance and Payouts. Leave everything else at None.
6. Click Create key, then click the key to copy it. It starts with rk_live_ (rk_test_ in a sandbox). Paste it here.
7. Refunds, accepting a dispute and ending a subscription at once always wait for your approval in the incentru Client.
8. To stop incentru, open Developers → API keys in Stripe and delete or roll the key.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `api_key` (Restricted key) | string | required, secret | A restricted key made for incentru in your Stripe account. It starts with rk_live_ (or rk_test_ in a sandbox) and lets incentru do only what you allowed when you made it. |
| `api_url` (Stripe API address) | url | advanced | Leave as it is. Stripe always answers at this address. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `accept_dispute` (Accept a dispute) | changes | Accepts a dispute: you give up the disputed amount and the customer keeps it. Only for disputes that are waiting for an answer. |
| `cancel_subscription` (Cancel a subscription at the end of its period) | changes | Sets a subscription to end when the period already paid for ends. The customer keeps access until then and is not charged again. Keep the subscription undoes it. |
| `cancel_subscription_now` (Cancel a subscription now) | changes | Ends a subscription at once. The customer loses access now and gets no refund for the rest of the period; refund a payment separately if one is owed. |
| `find_customers` (Find customers) | reads | Finds customers by exact email address, or by part of their name or email among the newest customers. With neither, lists customers newest first. |
| `get_balance` (Show the balance) | reads | Shows the money in the Stripe account for each currency: available to pay out now, and pending (not yet available). |
| `get_customer` (Look at a customer) | reads | Shows one customer, by id or email address, with their latest payments and subscriptions. |
| `get_dispute` (Look at a dispute) | reads | Shows one dispute: amount, reason, status, the day evidence is due, and the written evidence saved so far. |
| `get_payment` (Look at a payment) | reads | Shows one payment: amount, what was received and refunded, what is left to refund, currency, status, the customer, its charge and refunds. |
| `get_subscription` (Look at a subscription) | reads | Shows one subscription: customer, status, each price and quantity, the day it renews, and whether it is set to end. |
| `keep_subscription` (Keep a subscription) | changes | Undoes a cancellation at the end of the period, so the subscription renews as before. Only while the period has not ended. |
| `list_disputes` (List disputes) | reads | Lists disputes (chargebacks), those that need an answer first, soonest due first, with the amount, reason and the day evidence is due. open is every dispute not yet decided. |
| `list_payments` (List payments) | reads | Lists payments (PaymentIntents), newest first, with amount, status, what was refunded and the customer. Filters by status, a start day and a customer (id or email). Failed means the last try to charge failed. |
| `list_payouts` (List payouts) | reads | Lists payouts to your bank account, newest first, with amount, status, the day they arrive and why one failed. |
| `list_refunds` (List refunds) | reads | Lists refunds, newest first: amount, status, reason and the payment refunded. Filters by payment and a start day. |
| `list_subscriptions` (List subscriptions) | reads | Lists subscriptions, newest first, with the customer, plan, amount and the day they renew. past_due: a payment failed and Stripe is retrying; canceling: set to end at the end of the period. |
| `refund_payment` (Refund a payment) | changes | Refunds a payment to the card or account the customer paid with. Give an amount in the payment's currency, such as 12.50, or leave it empty to refund everything that is left. Stripe tells the customer's bank; the money reaches them in 5 to 10 business days. |
| `save_dispute_evidence` (Save evidence for a dispute) | changes | Saves written evidence on a dispute without submitting it, so it can still be changed. Give only the fields to set; others keep what was saved. Submit it in the Stripe Dashboard once it is complete. |

**Privacy defaults** on this connector's connections

- personal: `billing_address`, `customer_email_address`, `customer_email`, `customer_name`, `email`, `name`, `phone`, `shipping_address`
- identifier: `charge_id`, `customer_id`, `dashboard_url`, `dispute_id`, `next`, `payment_id`, `payout_id`, `price_id`, `refund_id`, `subscription_id`
- text: `access_activity_log`, `cancellation_policy_disclosure`, `cancellation_rebuttal`, `description`, `duplicate_charge_explanation`, `failure_message`, `failure`, `product_description`, `refund_policy_disclosure`, `refund_refusal_explanation`, `service_date`, `shipping_carrier`, `shipping_date`, `shipping_tracking_number`, `uncategorized_text`
- organisational: `account`, `amount`, `arrival_date`, `available`, `cancel_at`, `canceling`, `checks`, `count`, `created`, `currency`, `customers`, `delinquent`, `disputes`, `due_by`, `ended`, `ends`, `evidence_saved`, `evidence`, `failed`, `failure_code`, `failure_reason`, `interval`, `items`, `key`, `left_to_refund`, `live`, `method`, `mode`, `more`, `needs_response`, `ok`, `past_due`, `payments`, `payouts`, `pending`, `plan`, `quantity`, `reason`, `received`, `refunded`, `refunds`, `renews`, `saved`, `status`, `submitted`, `subscriptions`, `title`, `trial_end`
- `billing_address` hides behind a `value` placeholder
- `customer_email` hides behind a `email` placeholder
- `customer_email_address` hides behind a `email` placeholder
- `customer_name` hides behind a `name` placeholder
- `email` hides behind a `email` placeholder
- `name` hides behind a `name` placeholder
- `phone` hides behind a `phone` placeholder
- `shipping_address` hides behind a `value` placeholder
- holds text people outside an AI session can write
- privacy control **Dispute evidence and payment descriptions** (`evidence`): sets `product_description`, `access_activity_log`, `refund_refusal_explanation`, `cancellation_rebuttal`, `duplicate_charge_explanation`, `uncategorized_text`, `description` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Stripe API 2026-12-16.endive, with fixtures, not live

The compatibility report of each release lists the results with their dates.
