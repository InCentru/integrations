# Shopify

Look after your Shopify store's orders, shipping, refunds, products, prices, stock and customers.

## How to connect

Make an app in the Shopify Dev Dashboard, install it on your store, and paste its Client ID and Client secret here with your store's `.myshopify.com` address. The steps are in the setup list below. Shopify has stopped letting people make new custom apps in the store admin; if you already have one, its Admin API access token (it starts with `shpat_`) works instead of the Client ID and secret.

Refunds always wait for your approval and can't be taken back. The shop joins the "Refund an order" task: it looks up the order, refunds the amount given or everything that is left, and can write the refund in the order's note.

## Live tests

The live scenarios run against a Shopify development store with test payments (the Bogus Gateway) and an order paid that way. Do not run them on a store that takes real money: the refund scenario refunds 1.00 on that order every time it runs, and the shipping scenario marks the order as shipped and cancels the shipment. The products scenario changes the price and stock of one product option and puts them back.

Put these in a file:

```
SHOPIFY_SHOP=example-dev.myshopify.com
SHOPIFY_CLIENT_ID=...
SHOPIFY_CLIENT_SECRET=...
SHOPIFY_ORDER=#1001
SHOPIFY_VARIANT_ID=gid://shopify/ProductVariant/1234567890
SHOPIFY_CUSTOMER_EMAIL=jane.doe@example.com
```

Then run:

```
incentru connector test --live --env-file <file> integrations/shopify
```

<!-- generated below: do not edit -->

<a id="shopify"></a>

## Reference

Look after your Shopify store's orders, shipping, refunds, products, prices, stock and customers.

Key `shopify`, declarative module, version 1.10.0, published by incentru. Capabilities: test.

**Setup**

1. Open the Shopify Dev Dashboard with the link by the Client ID field, signed in with the account that owns your store. Click Apps → Create app, choose Start from Dev Dashboard, type incentru as the name and click Create.
2. On the app's Versions page, under Scopes, add these and click Release. Orders and refunds: read_orders, write_orders. Customers: read_customers. Products and prices: read_products, write_products. Stock: read_inventory, write_inventory. Shipping: read_merchant_managed_fulfillment_orders, write_merchant_managed_fulfillment_orders. To see orders older than 60 days: read_all_orders.
3. Click Install app, choose your store and click Install. The app and the store must belong to the same organization in the Dev Dashboard.
4. In the app's Settings → Access requests, open Protected customer data access, click Manage, choose the customer details (name, email, phone and address) and click Request access.
5. In the app's Settings, copy the Client ID and the Client secret.
6. An app made in the Shopify admin before 2026 still works: paste its Admin API access token (it starts with shpat_) instead of the Client ID and secret. New apps can't be made there any more.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `shop` (Store address) | string | required | Your store's address that ends in .myshopify.com, such as example-org.myshopify.com. The address of your store's admin page works too. |
| `client_id` (Client ID) | string |  | The Client ID of the app you made for incentru in the Shopify Dev Dashboard and installed on your store. |
| `client_secret` (Client secret) | string | secret | Shown next to the Client ID. incentru uses it to get a fresh access key from your store each day. |
| `access_token` (Admin API access token) | string | secret | Only instead of the Client ID and secret: the token of an app made earlier in the Shopify admin. It starts with shpat_. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_order_note` (Add to an order's note) | changes | Adds a line to the end of an order's note, which staff see on the order in Shopify admin. The customer does not see it. |
| `cancel_fulfilment` (Cancel a shipment) | changes | Cancels a shipment made with Mark an order as shipped, so its items are to ship again. The customer is not emailed. |
| `change_stock` (Add to or take from the stock) | changes | Changes how many of a product option can be sold at a location by a number, on top of sales made meanwhile. Needs the location if stocked at several. |
| `find_customers` (Find customers) | reads | Lists customers by name, email, Shopify search words (country:Romania, tag:wholesale) or change date, with order count and total spent. |
| `find_orders` (Find orders) | reads | Lists orders, newest or oldest first, by state, customer email, search text or date. Orders over 60 days old need the read_all_orders access. |
| `find_products` (Find products) | reads | Lists products by name, Shopify search words (sku:EX-MUG, vendor:Example) or change date, with price range and stock. Every status by default. |
| `fulfil_order` (Mark an order as shipped) | changes | Marks everything left on an order as shipped, with carrier and tracking number if given. Shopify emails the customer unless that is turned off. |
| `get_customer` (Look at a customer) | reads | Reads a customer by id or email: contact details, address, marketing email consent, note and their 10 latest orders. |
| `get_order` (Look at an order) | reads | Reads one order: items, paid, refunded and still refundable amounts, payment method, shipping address, shipments with tracking, and note. |
| `get_product` (Look at a product) | reads | Reads a product and its options (sizes, colours): price, crossed-out price, SKU and stock per location. Needs the product or one option. |
| `low_stock` (List what is running low) | reads | Lists options of active, stock-tracked products with at most a number left (5 by default) across all locations, fewest first. |
| `orders_to_ship` (List orders to ship) | reads | Lists open orders with items still to ship, oldest first, with what is left and where it goes. Only paid orders by default. |
| `refund_order` (Refund an order) | changes | Refunds a paid order the way it was paid: an amount or some items (with tax), plus shipping if asked. No restock. Needs approval; can't be undone. |
| `set_price` (Set a price) | changes | Sets a product option's price and, optionally, the crossed-out price that shows a sale. A product without options has one option too. |
| `set_stock` (Set how many are in stock) | changes | Sets how many of a product option can be sold at a location (a product without options has one too). Needs the location if stocked at several. |

**Privacy defaults** on this connector's connections

- personal: `address`, `city`, `company`, `customer_name`, `email`, `first_name`, `last_name`, `phone`, `ship_to`, `shipping_address`, `shipping_name`
- identifier: `admin_url`, `customer_id`, `tracking_number`, `tracking_url`
- text: `note`, `reason`
- organisational: `amount`, `available`, `before`, `can_refund`, `cancelled`, `carrier`, `change`, `changed`, `closed`, `compare_at_price`, `count`, `country`, `created`, `currency`, `current_quantity`, `current_total`, `customer_notified`, `development_store`, `found`, `fulfilment_id`, `fulfilment`, `left_to_refund`, `line_item_id`, `location_id`, `location`, `marketing`, `more`, `next_cursor`, `number`, `ok`, `options`, `order_id`, `orders_count`, `payment_method`, `payment`, `placed`, `plan`, `price_before`, `price_from`, `price_to`, `price`, `product_id`, `product`, `quantity`, `refund_id`, `refundable_quantity`, `refunded`, `shipped`, `shop`, `sku`, `sold_out`, `spent`, `state`, `status`, `stock`, `tags`, `to_ship`, `total`, `tracked`, `tracks_stock`, `type`, `updated`, `url`, `variant_id`, `variant`, `vendor`, `verified`
- `address` hides behind a `value` placeholder
- `city` hides behind a `value` placeholder
- `company` hides behind a `value` placeholder
- `customer_name` hides behind a `name` placeholder
- `email` hides behind a `email` placeholder
- `first_name` hides behind a `name` placeholder
- `last_name` hides behind a `name` placeholder
- `phone` hides behind a `phone` placeholder
- `ship_to` hides behind a `value` placeholder
- `shipping_address` hides behind a `value` placeholder
- `shipping_name` hides behind a `name` placeholder
- holds text people outside an AI session can write
- privacy control **Order and customer notes** (`notes`): sets `note`, `reason` to one of standin, summary, record, real; recommended: record
- recommended preset for new connections: `hide-people`

## Tested with

- Shopify API GraphQL Admin API 2026-10, with fixtures, not live

The compatibility report of each release lists the results with their dates.
