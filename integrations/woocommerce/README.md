# WooCommerce

Look after your WooCommerce shop's orders, shipping, customers, products, stock, coupons and reviews, refund orders and report sales.

<!-- generated below: do not edit -->

<a id="woocommerce"></a>

## Reference

Look after your WooCommerce shop's orders, shipping, customers, products, stock, coupons and reviews, refund orders and report sales.

Key `woocommerce`, declarative module, version 1.5.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to WordPress as an administrator or a shop manager.
2. Open Settings → Permalinks and choose any setting except Plain, then click Save Changes.
3. Open WooCommerce → Settings → Advanced → REST API and click Add key.
4. Type incentru as the description, choose your own account as the user, set Permissions to Read/Write, then click Generate API key.
5. Copy the consumer key and the consumer secret and paste them here with your shop's address. The secret is shown only once.
6. Your shop's address must start with https:// for WooCommerce to accept the key.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Shop address) | url | required | The address of your shop's website, as visitors see it. |
| `consumer_key` (Consumer key) | string | required, secret | Starts with ck_. WooCommerce makes it for incentru, and you can take it back at any time on the same page. |
| `consumer_secret` (Consumer secret) | string | required, secret | Starts with cs_. WooCommerce shows it only once, next to the consumer key, right after you make the key. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the site's certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (Certificate authority) | text | advanced | A PEM certificate authority to trust, for a site whose certificate a private authority signed. Empty uses the usual authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_order_note` (Add a note to an order) | changes | Adds a note to an order. A private note is seen only by the shop's staff; a note to the customer is also emailed to them. |
| `change_order_status` (Change an order's status) | changes | Moves an order to another status: pending payment, processing, on hold, completed or cancelled. WooCommerce may email the customer about it, as it does when you change the status yourself, and cancelling an order puts its items back in stock. To refund an order, use Refund an order. |
| `count_orders` (Count orders by status) | reads | Counts the shop's orders in each status: pending payment, processing, on hold, completed, cancelled, refunded and failed. |
| `create_coupon` (Create a coupon) | changes | Creates a coupon code customers type at checkout. It works as soon as it is created. |
| `delete_coupon` (Delete a coupon) | changes | Deletes a coupon for good; customers can no longer use its code. |
| `find_customers` (Find customers) | reads | Lists the customers with an account in the shop, newest first, by a search text or an email. People who bought as guests have no account: find them with Find orders. |
| `find_orders` (Find orders) | reads | Lists orders, newest first or oldest first, by status, customer, a search text or when they were placed. Give dates yourself: for orders placed more than 3 days ago, give placed_before as the date 3 days back. |
| `find_products` (Find products) | reads | Lists the shop's products, by a search text, a SKU, a status or whether they are in stock, with their prices and stock. |
| `get_coupon` (Read a coupon) | reads | Gives one coupon with its discount, limits and expiry date. |
| `get_customer` (Look at a customer) | reads | Shows one customer: their details and addresses, and their 10 latest orders. |
| `get_order` (Look at an order) | reads | Shows one order: what was bought, the totals, what was refunded and what is left to refund, the payment method, the customer and their addresses, and the order's notes. |
| `get_product` (Look at a product) | reads | Shows one product: its prices, stock and categories. For a product with sizes, colours or other options it lists each option with its own price and stock; give variation_id to look at one option. |
| `get_review` (Read a product review) | reads | Gives one product review with its text, rating and status. |
| `list_coupons` (List coupons) | reads | Lists the shop's coupons with their discount, expiry date and how often each was used. |
| `list_reviews` (List product reviews) | reads | Lists product reviews, newest first, by status or product. |
| `low_stock` (List what is running low) | reads | Lists the published products, and the sizes, colours or other options of products that have them, that are sold out or whose stock is at or below the shop's low-stock amount. |
| `mark_orders_shipped` (Mark orders as shipped) | changes | Completes up to 100 orders that are waiting to be shipped (status processing); orders in another status are skipped and listed. WooCommerce emails each customer that the order is complete. An optional note is added to each completed order for the shop's staff only, such as a tracking number. |
| `orders_to_ship` (List orders to ship) | reads | Lists the orders waiting to be shipped (status processing), oldest first, with the shipping name, address and items, how many days each has waited since it was paid, and a packing list that adds up each product across them. |
| `refund_order` (Refund an order) | changes | Refunds part or all of an order. With return_money true, the payment provider the customer paid with (such as Stripe or PayPal) sends the money back; with false, the refund is only recorded, for money you returned another way. Items are not put back in stock. |
| `sales_report` (Report sales) | reads | Adds up the shop's sales between two dates: totals, each day's sales and orders, and the best-selling products. |
| `set_review_status` (Approve, hold or mark a review as spam) | changes | Approves a product review so it shows on the shop, holds it for approval, marks it as spam or moves it to the trash. |
| `set_stock` (Set how many are in stock) | changes | Sets the number in stock of a product, or of one size, colour or other option of a product, and turns on stock tracking for it. |
| `update_coupon` (Change a coupon) | changes | Changes a coupon's discount, expiry date or usage limit; what is not given stays as it is. |
| `update_product` (Change a product's price or status) | changes | Changes the regular price or the sale price of a product, or of one size, colour or other option, ends a sale, or publishes a product, makes it a draft or makes it private. |

**Privacy defaults** on this connector's connections

- personal: `author`, `billing_address`, `company`, `customer_name`, `email`, `phone`, `reviewer_email`, `reviewer`, `shipping_address`, `shipping_name`
- identifier: `customer_id`, `username`
- text: `customer_note`, `description`, `note`, `reason`, `review`
- organisational: `amount`, `categories`, `checked`, `code`, `completed`, `count`, `country`, `coupon_id`, `coupons`, `created_gmt`, `created`, `currency`, `date`, `days`, `deleted`, `discount_total`, `discount_type`, `discounts`, `expires`, `found`, `free_shipping`, `individual_use`, `items_count`, `items`, `label`, `left_to_refund`, `line_id`, `link`, `low_stock_at`, `low`, `manages_stock`, `minimum_spend`, `modified_gmt`, `money_returned`, `more`, `net_sales`, `next_page`, `note_id`, `number`, `ok`, `on_sale`, `order_id`, `orders_count`, `orders`, `packing_list`, `paid`, `paying`, `payment_method`, `placed_gmt`, `placed`, `price`, `product_id`, `product`, `quantity`, `rating`, `refund_id`, `refunded`, `refunds`, `registered_gmt`, `registered`, `regular_price`, `review_id`, `reviews`, `sale_price`, `sales`, `shipped`, `shipping_method`, `shipping_total`, `shipping`, `skipped`, `sku`, `sold_out`, `status`, `stock_status`, `stock`, `tax`, `to_customer`, `top_products`, `total_sales`, `total_tax`, `total`, `type`, `updated`, `usage_limit_per_person`, `usage_limit`, `used`, `variation_id`, `variation`, `verified`, `waiting_days`
- `author` hides behind a `name` placeholder
- `billing_address` hides behind a `value` placeholder
- `company` hides behind a `value` placeholder
- `customer_name` hides behind a `name` placeholder
- `email` hides behind a `email` placeholder
- `phone` hides behind a `phone` placeholder
- `shipping_address` hides behind a `value` placeholder
- `shipping_name` hides behind a `name` placeholder
- holds text people outside an AI session can write
- privacy control **Order notes and customer messages** (`notes`): sets `customer_note`, `note`, `reason` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- WooCommerce 11.3.1, live
- WooCommerce 11.2.2, live
- WooCommerce API WooCommerce REST API v3, with fixtures, not live

The compatibility report of each release lists the results with their dates.
