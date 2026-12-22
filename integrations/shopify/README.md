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

Key `shopify`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. Open the Shopify Dev Dashboard and sign in with the account that owns your store.
2. Click Apps → Create app, choose Start from Dev Dashboard, type incentru as the name and click Create.
3. On the app's Versions page, under Scopes, add: read_orders, write_orders, read_customers, read_products, write_products, read_inventory, write_inventory, read_merchant_managed_fulfillment_orders, write_merchant_managed_fulfillment_orders. Add read_all_orders too to see orders older than 60 days. Then click Release.
4. Click Install app, choose your store and click Install.
5. In the app's Settings → Access requests, open Protected customer data access, click Manage, choose the customer details (name, email, phone and address) and click Request access.
6. In the app's Settings, copy the Client ID and the Client secret and paste them here with your store's .myshopify.com address.
7. The app and the store must belong to the same organization in the Dev Dashboard.
8. Already have an app made in the Shopify admin under Settings → Apps → Develop apps? Paste its Admin API access token (it starts with shpat_) instead of the Client ID and secret.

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
| `find_customers` (Find customers) | reads | Lists customers by name, email address or a search text in Shopify's search words (such as country:Romania or tag:wholesale), or changed since a date, with how many orders they placed and what they spent. |
| `find_orders` (Find orders) | reads | Lists orders, newest first or oldest first: all of them, or those still to be paid, still to be shipped, open, closed or cancelled, by a customer's email address or a search text, placed since a date. Shopify shows orders older than 60 days only to an app with the read_all_orders access. |
| `find_products` (Find products) | reads | Lists products by name, by a search text in Shopify's search words (such as sku:EX-MUG or vendor:Example) or changed since a date, with their price range and how many are in stock. Every status when status is empty. |
| `fulfil_order` (Mark an order as shipped) | changes | Marks everything still to ship on an order as shipped, with the carrier and tracking number when given. Shopify emails the customer the shipping confirmation when notify_customer is true. |
| `get_customer` (Look at a customer) | reads | Reads one customer, by id or email address: contact details, address, whether they agreed to marketing email, their note, and their 10 latest orders. |
| `get_order` (Look at an order) | reads | Reads one order: what is in it, what was paid and refunded and what is left to refund, how it is paid, where it ships, its shipments with tracking, and its note. |
| `get_product` (Look at a product) | reads | Reads one product with each of its options (sizes, colours and so on): price, the price shown crossed out, SKU, and how many are in stock at each location. Give the product, or one option of it with variant_id. |
| `low_stock` (List what is running low) | reads | Lists the options of active products whose stock Shopify tracks and that have at most a number left (5 when empty) across all locations, fewest first. |
| `orders_to_ship` (List orders to ship) | reads | Lists the open orders that still have items to ship, oldest first, with what is left to ship in each and where it goes. By default only paid orders. |
| `refund_order` (Refund an order) | changes | Gives money back on a paid order, through the way the customer paid: an amount, or the price of some items (with their tax), and the shipping if asked. Stock is not changed: use Set how many are in stock for items that come back. It always waits for your approval, and can't be taken back. |
| `set_price` (Set a price) | changes | Sets the price of a product option, and optionally the price shown crossed out next to it (compare_at_price) to show it on sale. A product with one option has one variant_id too: find it with Look at a product. |
| `set_stock` (Set how many are in stock) | changes | Sets how many of a product option are available to sell at a location. A product with one option has one variant_id too: find it with Look at a product. When the option is stocked at more than one location, say which with location_id. |

**Privacy defaults** on this connector's connections

- personal: `address`, `city`, `company`, `customer_name`, `email`, `first_name`, `last_name`, `phone`, `ship_to`, `shipping_address`, `shipping_name`
- identifier: `admin_url`, `customer_id`, `tracking_number`, `tracking_url`
- text: `note`, `reason`
- organisational: `amount`, `available`, `before`, `can_refund`, `cancelled`, `carrier`, `change`, `closed`, `compare_at_price`, `count`, `country`, `created`, `currency`, `current_quantity`, `current_total`, `customer_notified`, `development_store`, `found`, `fulfilment_id`, `fulfilment`, `left_to_refund`, `line_item_id`, `location_id`, `location`, `marketing`, `more`, `next_cursor`, `number`, `ok`, `options`, `order_id`, `orders_count`, `payment_method`, `payment`, `placed`, `plan`, `price_before`, `price_from`, `price_to`, `price`, `product_id`, `product`, `quantity`, `refund_id`, `refundable_quantity`, `refunded`, `shipped`, `shop`, `sku`, `sold_out`, `spent`, `state`, `status`, `stock`, `tags`, `to_ship`, `total`, `tracked`, `tracks_stock`, `type`, `updated`, `url`, `variant_id`, `variant`, `vendor`, `verified`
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
