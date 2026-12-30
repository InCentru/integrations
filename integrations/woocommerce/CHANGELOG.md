# Changelog

## 1.18.0

- Start from a script recognises an old script that works with WooCommerce.
- Needs incentru 0.5.0 or later.

## 1.17.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.16.0

- The refund sentence names the amount with two decimals and the order's currency, such as "Send money back for order #1038 (Lucas Moreau): 36.90 EUR", in English and Romanian.

## 1.15.0

- The check step, approvals and the activity say each change of the ready-made tasks in one sentence with the names in it, in English and Romanian.
- What a refund goes back through is said in Romanian too.
- Orders are called by their number, such as #1042, in every language.
- Needs an incentru release that reads declarative language 20.

## 1.14.0

- Tells customers from the people who run the shop: only customers and subscribers count as outside your organisation. Shop managers and administrators count among those who have access.
- Find customers gives the role of each account.

## 1.13.0

- Setting the stock, or putting on sale, a product that has sizes, colours or other options now says in the preview that the row must name one of them, by its SKU or name, instead of saying it is ready or that there is nothing to change.
- The message for a product with options no longer speaks of an option's number.

## 1.12.0

- A spreadsheet with a SKU column finds sizes, colours and other options by their own SKU, so a stock or price list with a row per option works. An option without a SKU of its own is found by its name or number in a Product column.
- Pick a size or colour in a form the way you pick a product. Setting the stock, changing a price, ending a sale and undoing them work on it.
- New action: list the options of every product, with their SKU, price and stock.

## 1.11.0

- Setting the number in stock can be undone. The undo takes back the difference, so sales made meanwhile still count. A product whose stock was not tracked before has no undo.
- Changing a product's price or status can be undone, with the sale's dates.
- New action: add to or take from the stock by a number.
- Products are found by their SKU too, so a spreadsheet with a SKU column works.
- Find products, given the SKU of a size or colour, shows the product and that option's id. It used to show the option's id as the product's.
- Look at a product shows when a sale starts and ends.

## 1.10.0

- Connect with one button: approve incentru in WordPress, and there is no key to copy. This needs WordPress 7.0 or newer; an older one keeps the form. Keys you already use keep working.
- The form takes a WordPress username and an application password too, not only a consumer key and secret.
- incentru recognises a WooCommerce shop from its address.
- Shorter setup steps.
- Needs an incentru release that reads declarative language 13.

## 1.9.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the customer, the order, the product or the coupon in a form from a list instead of typing its id.

## 1.8.0

- The tasks that needed an AI tool now run without one: find orders stuck in processing, sum up the orders since a day, refund part of an order, complete orders that have shipped, put a product on sale, and look up a customer's other orders.
- New task: end a sale.
- A new coupon can be undone: it used to fail because the coupon's ID was missing.

## 1.7.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.6.0

- The ready-made reports list the best-selling products of the period next to the sales.

## 1.5.0

- Watches for routines: paid orders that haven't shipped in 2 days, new paid orders (with their total, for routines about big orders), and products that are sold out or running low.
- The list of orders to ship says how many days each order has waited since it was paid.
- Needs an incentru release that reads declarative language 7.

## 1.4.0

- Tasks incentru can run for you, after showing you every change and getting your OK: see what is running low, set the stock of a product after a delivery (with undo), and see the orders waiting to ship with a packing list, then, if you choose, mark them as shipped (the shop emails each customer).
- Joins the "Refund an order" task: looks up the order, sends the money back through the payment provider and, if you choose, tells the customer in a note on the order. Leave the amount empty to refund everything that is left.
- Joins the "Make a report" task with the shop's sales for the period.
- Needs an incentru release that reads declarative language 6.

## 1.3.0

- incentru can now list your WooCommerce customers, orders, products and coupons on this computer, so you can find them and see what changed. Needs an incentru release that reads declarative language 5.
- Find customers, Find orders, Find products and List coupons can read a long list one page of 100 at a time, and the last three can list only what changed after a date.

## 1.2.0

- Lists, creates, changes and deletes coupons.
- Lists product reviews and approves them, holds them, marks them as spam or moves them to the trash.
- Lists the orders waiting to be shipped with a packing list that adds up each product, and marks up to 100 of them as shipped, with an optional note such as a tracking number.
- Reports sales between two dates: totals, each day's sales and the best-selling products.

## 1.1.1

- Shows the changes it asks you to approve in Romanian too.

## 1.1.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.0.2

- Refunding an order always waits for your approval, even when approval of changes is turned off.

## 1.0.1

- Signs in to WooCommerce with the standard sign-in rule for a key and secret; nothing changes for you.

## 1.0.0

- Orders, customers, products and stock in a WooCommerce shop: find and look at orders, change their
  status, add notes, refund them, list what is running low, set stock and change prices.
- Customers' names, addresses, emails and phone numbers are hidden from your AI by default; order
  totals and statuses are shown.
