# Changelog

## 1.3.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.2.0

- Watches for routines: paid orders that haven't shipped in 2 days, and products that are sold out or running low.
- Needs an incentru release that reads declarative language 7.

## 1.1.0

- Joins the "Refund an order" task: looks up the order, refunds the amount you give, or everything that is left, through the way the customer paid and, if you choose, writes the refund in the order's note. The customer isn't emailed; Shopify keeps the refund and its reason on the order.
- Look at an order shows how much is left to refund.
- Needs an incentru release that reads declarative language 6.

## 1.0.0

- Finds orders, shows one order in full, and lists the orders still to ship with what is left in each.
- Marks an order as shipped with its tracking number, and cancels a shipment.
- Refunds an amount or some items of an order, always after your approval in the incentru Client.
- Adds a line to an order's note.
- Finds products, shows each option's price and stock by location, lists what is running low, and sets stock and prices.
- Finds customers and shows one with their latest orders.
- Connects with an app made in the Shopify Dev Dashboard, or with the access token of an app made earlier in the Shopify admin.
- incentru can list your Shopify customers, orders and products on this computer, so you can find them and see what changed.
