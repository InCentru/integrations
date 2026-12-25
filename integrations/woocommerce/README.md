# WooCommerce

Look after your WooCommerce shop's orders, shipping, customers, products, stock, coupons and reviews, refund orders and report sales.

## Products and SKUs

A spreadsheet with a SKU column finds products, and their sizes, colours and other options, each by its own SKU. For a product with options, give the option's SKU: each option has its own stock and price.

A SKU column is looked up by SKU only. For an option without a SKU of its own, use a column called Product with the option's name, such as "Example T-shirt (Size: L)", or its number. A new product or option is found after the next refresh of the lists.

<!-- generated below: do not edit -->

<a id="woocommerce"></a>

## Reference

Look after your WooCommerce shop's orders, shipping, customers, products, stock, coupons and reviews, refund orders and report sales.

Key `woocommerce`, declarative module, version 1.14.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to WordPress as an administrator or a shop manager and approve incentru. WordPress makes a password for incentru alone.
2. In WordPress, Settings → Permalinks must be set to anything except Plain, and the shop's address must start with https://.
3. On a WordPress older than 7.0, make a key with the link by the first field instead: type incentru as the description, choose your own account as the user, set Permissions to Read/Write and click Generate API key. Copy the consumer key and the consumer secret; the secret is shown only once.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Shop address) | url | required | The address of your shop's website, as visitors see it. |
| `consumer_key` (Consumer key or username) | string | required, secret | A consumer key starts with ck_, and WooCommerce makes it for incentru. With an application password, give your WordPress username here. You can take either back at any time. |
| `consumer_secret` (Consumer secret or password) | string | required, secret | The consumer secret starts with cs_, and WooCommerce shows it only once, right after you make the key. With a username, give an application password WordPress made for incentru. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Check the site's certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (Certificate authority) | text | advanced | A PEM certificate authority to trust, for a site whose certificate a private authority signed. Empty uses the usual authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_order_note` (Add a note to an order) | changes | Adds a note to an order. A private note is seen only by the shop's staff; a note to the customer is also emailed to them. |
| `change_order_status` (Change an order's status) | changes | Sets an order to pending payment, processing, on hold, completed or cancelled. May email the customer; cancelling restocks the items. To refund, use Refund an order. |
| `change_stock` (Add to or take from the stock) | changes | Changes the number in stock of a product, or of one of its options, by a number, on top of sales made meanwhile. Its stock must be tracked. |
| `count_orders` (Count orders by status) | reads | Counts the shop's orders in each status: pending payment, processing, on hold, completed, cancelled, refunded and failed. |
| `create_coupon` (Create a coupon) | changes | Creates a coupon code customers type at checkout. It works as soon as it is created. |
| `delete_coupon` (Delete a coupon) | changes | Deletes a coupon for good; customers can no longer use its code. |
| `find_customers` (Find customers) | reads | Lists customers with a shop account, newest first, by search text or email. Guest buyers have no account: find them with Find orders. |
| `find_orders` (Find orders) | reads | Lists orders, newest or oldest first, by status, customer, text or date placed. For orders over 3 days old, ask for those placed before the day 3 days ago. |
| `find_products` (Find products) | reads | Lists the shop's products, by a search text, a SKU, a status or whether they are in stock, with their prices and stock. |
| `get_coupon` (Read a coupon) | reads | Gives one coupon with its discount, limits and expiry date. |
| `get_customer` (Look at a customer) | reads | Shows one customer: their details and addresses, and their 10 latest orders. |
| `get_order` (Look at an order) | reads | Shows one order: items, totals, amounts refunded and still refundable, payment method, the customer and their addresses, and the order's notes. |
| `get_product` (Look at a product) | reads | Shows one product's prices, stock and categories, and each option (size, colour) with its price and stock, or only one option. |
| `get_review` (Read a product review) | reads | Gives one product review with its text, rating and status. |
| `list_coupons` (List coupons) | reads | Lists the shop's coupons with their discount, expiry date and how often each was used. |
| `list_options` (List product options) | reads | Lists the sizes, colours and other options of every product, 100 at a time, each with its own SKU, price and stock. For one product use Look at a product; for one SKU use Find products. |
| `list_reviews` (List product reviews) | reads | Lists product reviews, newest first, by status or product. |
| `low_stock` (List what is running low) | reads | Lists published products, and their options (sizes, colours), that are sold out or at or below the shop's low-stock amount. |
| `mark_orders_shipped` (Mark orders as shipped) | changes | Completes up to 100 orders in processing; others are skipped and listed. Customers are emailed. An optional note, for staff only, goes on each. |
| `orders_to_ship` (List orders to ship) | reads | Lists orders in processing, oldest first: shipping name and address, items, days waited since payment, and a packing list totalling each product. |
| `refund_order` (Refund an order) | changes | Refunds part or all of an order: sends the money back through the payment provider, or only records the refund. Items are not restocked. |
| `restore_product` (Put a product's prices and status back) | changes | Puts back the prices, sale dates and status a product or option had. What is empty stays as it is; none clears a price or a date. |
| `sales_report` (Report sales) | reads | Adds up the shop's sales between two dates: totals, each day's sales and orders, and the best-selling products. |
| `set_review_status` (Approve, hold or mark a review as spam) | changes | Approves a product review so it shows on the shop, holds it for approval, marks it as spam or moves it to the trash. |
| `set_stock` (Set how many are in stock) | changes | Sets the number in stock of a product, or of one size, colour or other option of a product, and turns on stock tracking for it. |
| `update_coupon` (Change a coupon) | changes | Changes a coupon's discount, expiry date or usage limit; what is not given stays as it is. |
| `update_product` (Change a product's price or status) | changes | Changes the regular or sale price of a product or one of its options, ends a sale, or sets it published, draft or private. |

**Privacy defaults** on this connector's connections

- personal: `author`, `billing_address`, `company`, `customer_name`, `email`, `phone`, `reviewer_email`, `reviewer`, `shipping_address`, `shipping_name`
- identifier: `customer_id`, `username`
- text: `customer_note`, `description`, `note`, `reason`, `review`
- organisational: `amount`, `categories`, `change`, `changed`, `checked`, `code`, `completed`, `count`, `country`, `coupon_id`, `coupons`, `created_gmt`, `created`, `currency`, `date`, `days`, `deleted`, `discount_total`, `discount_type`, `discounts`, `expires`, `found`, `free_shipping`, `individual_use`, `items_count`, `items`, `label`, `left_to_refund`, `line_id`, `link`, `low_stock_at`, `low`, `manages_stock`, `minimum_spend`, `modified_gmt`, `money_returned`, `more`, `net_sales`, `next_page`, `note_id`, `number`, `ok`, `on_sale`, `options`, `order_id`, `orders_count`, `orders`, `packing_list`, `paid`, `paying`, `payment_method`, `placed_gmt`, `placed`, `previous_regular_price`, `previous_sale_from`, `previous_sale_price`, `previous_sale_to`, `previous_status`, `previous_stock`, `price`, `product_id`, `product`, `quantity`, `rating`, `refund_id`, `refunded`, `refunds`, `registered_gmt`, `registered`, `regular_price`, `review_id`, `reviews`, `role`, `sale_from`, `sale_price`, `sale_to`, `sales`, `shipped`, `shipping_method`, `shipping_total`, `shipping`, `skipped`, `sku`, `sold_out`, `status`, `stock_status`, `stock`, `tax`, `to_customer`, `top_products`, `total_sales`, `total_tax`, `total`, `type`, `updated`, `usage_limit_per_person`, `usage_limit`, `used`, `variation_id`, `variation`, `verified`, `waiting_days`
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
