# Changelog

## 1.12.0

- Start from a script recognises an old script that works with Shopify.
- Needs incentru 0.5.0 or later.

## 1.11.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.10.0

- Customers are marked as people outside your organisation, so they are not counted among those who have access.

## 1.9.0

- Orders older than 60 days are no longer noted as removed when Shopify stops listing them.
- Needs an incentru release that reads declarative language 15.

## 1.8.2

- Refund an order: the texts of each item to refund are translated into Romanian.

## 1.8.1

- Undoing a shipment now cancels it. An email already sent to the customer stays sent.

## 1.8.0

- The connection check names each scope the app lacks.
- The setup says what each scope is for, and that new apps can't be made in the Shopify admin any more.
- incentru recognises a Shopify store from its address, and fills in its .myshopify.com address.
- Needs an incentru release that reads declarative language 13.

## 1.7.0

- Undoing a new stock takes back only the difference, so sales made in between stay counted. It can also be undone when you run it outside a task.
- Add to the stock, or take from it, by a number.
- Needs an incentru release that reads declarative language 9.

## 1.6.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the order, the product or the customer in a form from a list instead of typing its id.

## 1.5.0

- The tasks that needed an AI tool now run without one: sum up the orders since a day, refund part of an order, update stock after a delivery, put a product on sale, and look up a customer's orders.
- New task: end a sale.
- A new price and a new stock can be undone: incentru puts back what was there before.

## 1.4.0

- Mark an order as shipped as a task with steps: pick the order, give the carrier and tracking number, and choose whether Shopify emails the customer. An order that has already shipped or was cancelled is left alone.
- The tasks that list the orders to ship and the products running low now run as steps and show their lists.
- A Shop section for the report: how many orders wait to ship and since when, the oldest of them, and the products running low.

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
