# PrestaShop

Look after your PrestaShop shop: orders, tracking numbers, stock, prices, sales, vouchers, customers and employees.

It works through the shop's webservice, which is part of PrestaShop 8 and 9.

- **Refunds** are not here: the webservice can write a credit slip, but it moves no money. Refund an
  order in the back office.
- **Times** are the shop's own local time, without a zone, as PrestaShop gives them. How many days an
  order has waited can be off by some hours for that reason.
- **Answers to customers** are written in PrestaShop. The webservice doesn't let a key send them.

## Someone is joining

The new employee gets the permission profile of the colleague you pick. The webservice of PrestaShop shows a profile only as a
number, so without a colleague who is an employee no account is made. Profile 1 is the super admin: it is copied only when you
tick that step. If your shop has a profile of its own with wide permissions, pick a colleague with another one.

People sign in with their email address. Undoing it turns the account off; PrestaShop keeps it, so the address stays in use.

<!-- generated below: do not edit -->

<a id="prestashop"></a>

## Reference

Look after your PrestaShop shop: orders, tracking numbers, stock, prices, sales, vouchers, customers and employees.

Key `prestashop`, declarative module, version 1.3.0, published by incentru. Capabilities: test.

**Setup**

1. In the back office, open Advanced Parameters → Webservice, set Enable PrestaShop's webservice to Yes and save.
2. Click Add new webservice key, click Generate, and type incentru as the description.
3. Under Permissions, tick View (GET) for orders, order_states, order_histories, order_carriers, customers, addresses, countries, currencies, products, combinations, product_option_values, stock_availables, specific_prices, cart_rules, customer_threads, customer_messages, employees, groups and languages.
4. For changes, tick also: Add (POST) for order_histories, specific_prices, customers, cart_rules and employees; Patch (PATCH) for order_carriers, stock_availables, products, customers and cart_rules; Modify (PUT) for employees; Delete (DELETE) for specific_prices.
5. Save, and paste the key here with the address of your shop.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Shop address) | url | required | The address customers open your shop at. |
| `api_key` (Webservice key) | string | required, secret | A key of the PrestaShop webservice. incentru can do only what the key has permissions for. |
| `admin_folder` (Back office folder) | string | advanced | Only for links to the back office: the part of its address after the shop, such as admin123abc. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `change_order_state` (Change the state of an order) | changes | Changes an order's state. The first paid state makes an invoice and takes the products from stock; canceling puts them back. |
| `create_customer` (Create a customer) | changes | Adds a customer account to the shop. PrestaShop sends no email about it. |
| `create_employee` (Create an employee) | changes | Adds a person who can sign in to the back office. PrestaShop sends no email about it, so give them the password yourself. |
| `create_voucher` (Make a voucher) | changes | Makes a voucher code that takes a percent or an amount off an order. |
| `customer_messages` (Read customer messages) | reads | Lists the conversations customers started with the shop, with the last message of each. Answer them in PrestaShop. |
| `end_sale` (End a sale) | changes | Takes the reduction for every customer off a product. Special prices for some customers or countries stay. |
| `find_customers` (Find customers) | reads | Lists customers, or finds them by email address or name. |
| `find_orders` (Find orders) | reads | Lists orders, the newest first: by state, customer, reference or the days they were placed. |
| `find_products` (Find products) | reads | Lists products with their price without tax and their stock, or finds them by name or reference. |
| `get_order` (Read an order) | reads | Shows one order: what was bought, the delivery address, the tracking number and the states it went through. |
| `get_product` (Read a product) | reads | Shows one product: its price without tax, its stock, the stock of each combination such as a size or a colour, and its sales. |
| `list_employees` (List employees) | reads | Lists the people who can sign in to the back office, or finds one by email address or id. |
| `list_order_states` (List order states) | reads | Lists the states an order can have, and whether each counts as paid or shipped. |
| `list_people` (List people) | reads | Lists all accounts: employees, on the first page, and customers. An employee who is also a customer is listed once. |
| `list_sales` (List sales) | reads | Lists the products that are on sale, with their reductions and when each ends. A sale that starts later is listed with its first day. |
| `list_vouchers` (List vouchers) | reads | Lists the vouchers customers can use, or finds one by its code. |
| `low_stock` (Find low stock) | reads | Lists products and combinations on sale in the shop with few left, lowest first. Reads up to 2000 stock entries and lists up to 200. |
| `orders_to_ship` (Orders to ship) | reads | Lists the orders that are paid and not shipped, the oldest first, with how many days ago each was placed. It reads up to 1000 of them. |
| `put_on_sale` (Put a product on sale) | changes | Gives a product a reduction for every customer, by a percent or an amount, until a day or until the sale is ended. |
| `sales_report` (Report sales) | reads | Adds up valid orders in a period, in the shop's currency: total, count, average and ten best days (up to 3000 orders). From 6000 orders, choose fewer days. |
| `set_stock` (Set the stock) | changes | Sets how many of a product the shop has left, or of one of its combinations, such as a size or a colour. |
| `set_tracking` (Set the tracking number) | changes | Writes the tracking number of the parcel on an order. |
| `turn_off_customer` (Turn a customer's account off) | changes | Stops a customer from signing in to the shop. Their orders stay. |
| `turn_off_employee` (Turn an employee's account off) | changes | Stops an employee from signing in to the back office. What they did stays. |
| `turn_off_voucher` (Turn a voucher off) | changes | Stops customers from using a voucher. |
| `turn_on_customer` (Turn a customer's account on) | changes | Lets a customer sign in to the shop again. |
| `turn_on_employee` (Turn an employee's account on) | changes | Lets an employee sign in to the back office again. |
| `turn_on_voucher` (Turn a voucher on) | changes | Lets customers use a voucher again. |
| `update_product` (Change a product) | changes | Changes the price without tax of a product, or shows or hides it in the shop. |

**Privacy defaults** on this connector's connections

- personal: `customer`, `delivery_address`, `email`, `login`, `name`, `phone`
- identifier: `combination_id`, `conversation_id`, `customer_id`, `employee_id`, `link`, `order_id`, `person_id`, `product_id`, `sale_id`, `shop_id`, `state_id`, `voucher_id`
- text: `text`
- organisational: `active`, `amount`, `average`, `best_days`, `changed`, `code`, `combinations`, `count`, `created`, `currency`, `customer_is_told`, `date`, `for_everyone`, `from_customer`, `from`, `guest`, `history`, `items`, `kind`, `left`, `lines`, `messages`, `more`, `next_page`, `options`, `orders`, `paid`, `payment`, `percent`, `placed`, `previous_active`, `previous_number`, `previous_price`, `previous_state`, `previous_stock`, `price`, `product_reference`, `product`, `profile_id`, `quantity`, `reference`, `sales`, `shipped`, `state`, `states`, `status`, `stock`, `super_admin`, `total`, `tracking_number`, `until`, `updated`, `variants`, `voucher`, `waiting_days`, `with_tax`
- holds text people outside an AI session can write
- privacy control **Customer messages** (`message_text`): sets `text` to one of standin, summary, record, real; recommended: summary
- recommended preset for new connections: `hide-people`

## Tested with

- PrestaShop 9.2.2, live
- PrestaShop 8.2.9, live
- PrestaShop API Webservice (/api), with fixtures, not live

The compatibility report of each release lists the results with their dates.
