# Odoo

Work with contacts, quotations and orders, invoices and payments, opportunities, employees and users in Odoo.

It uses the JSON-2 API, which Odoo has since version 19.

- **Apps:** what works depends on the apps your Odoo has. An app that isn't installed is reported as
  missing, and the rest works without it.
- **Keys end:** a key of a person who isn't an administrator lasts at most 90 days. Make a new one
  before it ends.
- **Odoo Online** lets outside programs connect only on the Custom plan.
- **Payments** are written in the books. No money moves.
- **Reminders** go through Odoo's own email, which queues them. Odoo doesn't say whether one arrived.

## Someone is joining

The new user gets the groups of the colleague you pick, except those that give administrator rights, which are added only when you
tick that step. Those are the groups that hold Odoo's own Access Rights or Settings rights, and the groups whose name says
administrator, such as Sales / Administrator. The key has to belong to an administrator, because only administrators manage users.

When the Employees app is installed, the person also gets an employee record tied to their user, in the department of the
colleague, unless they have a record already.

People sign in with their email address. Undoing it archives the employee record and turns the user off; Odoo keeps both, so the
address stays in use.

## Someone changes team

Pick the person and a colleague from their new team. They leave the groups the colleague is not in and join the ones the colleague is
in. Groups with administrator rights are given only when you tick that step. Whether someone is an internal, portal or public user
never changes. Rights that come through another group follow that group. The employee record and its department stay as they are.

<!-- generated below: do not edit -->

<a id="odoo"></a>

## Reference

Work with contacts, quotations and orders, invoices and payments, opportunities, employees and users in Odoo.

Key `odoo`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. Choose the user incentru works as. It needs rights in the apps you want to use: Sales for opportunities and quotations, Invoicing for invoices, Employees for employees. Only an administrator can manage users.
2. Sign in as that user, click your name at the top right, choose My Preferences and open the Security tab.
3. Click New API Key, type incentru as the name and choose how long it lasts. A key of a person who isn't an administrator lasts at most 90 days: make a new one before it ends.
4. Copy the key straight away, because Odoo shows it only once, and paste it here with the address of your Odoo.
5. It works with Odoo 19 and later. On Odoo Online, outside programs may connect only on the Custom plan.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Server address) | url | required | The address you open Odoo at. |
| `api_key` (API key) | string | required, secret | An API key of an Odoo user. incentru sees and changes only what that user may. |
| `database` (Database) | string | advanced | Only when the server has more than one database: the name of yours. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_group` (Add a user to a group) | changes | Gives a person the rights of a group. |
| `archive_contact` (Archive a contact) | changes | Hides a contact from the lists. Its orders and invoices stay. |
| `archive_employee` (Archive an employee) | changes | Takes a person who left off the list of employees. Their history stays. Their sign-in is a separate account: turn it off too. |
| `assign_opportunity` (Give an opportunity to a salesperson) | changes | Makes a person the salesperson of an opportunity. |
| `cancel_order` (Cancel an order) | changes | Cancels a quotation or a sales order. The customer gets no email. |
| `cancel_payment` (Cancel a payment) | changes | Takes a recorded payment out of the books, so the invoice is owed again. It moves no money. |
| `confirm_order` (Confirm a quotation) | changes | Turns a quotation into a sales order. |
| `create_contact` (Create a contact) | changes | Adds a person or a company to the contacts. |
| `create_employee` (Create an employee) | changes | Adds a person to the Employees app, in a department and tied to their user when you give one. Needs rights in the Employees app. |
| `create_user` (Create a user) | changes | Adds a person who can sign in, and emails them an invitation unless told not to. On Odoo Online and Enterprise every user is paid for. |
| `find_contacts` (Find contacts) | reads | Lists companies and people in the contacts, or finds them by name, email address or phone number. |
| `get_contact` (Read a contact) | reads | Shows one contact with the address, the tax number, and what they owe and are owed when the account may see it. |
| `get_group_member` (See if someone is in a group) | reads | Says whether a person has the rights of a group, with the names of both. |
| `hand_over_sales` (Hand over opportunities and quotations) | changes | Makes one salesperson responsible for the open opportunities and quotations of another: the ones given, or up to 1000 of each. |
| `installed_apps` (List installed apps) | reads | Lists the apps this Odoo has, such as CRM, Sales or Invoicing. |
| `invoice_totals` (Add up invoices) | reads | Adds up posted invoices and supplier bills dated in a period, in company currency: invoiced and still owed. Credit notes count as minus. |
| `list_employees` (List employees) | reads | Lists employees with their job, department and manager, or those whose contract ends by a day. |
| `list_groups` (List groups) | reads | Lists the groups that give users their rights, with who is in each, and whether a group gives administrator rights. |
| `list_invoices` (List invoices and bills) | reads | Lists customer invoices or supplier bills, newest first, by state, contact or dates. Credit notes are marked, and what is still to give back counts as minus. |
| `list_opportunities` (List opportunities) | reads | Lists CRM opportunities, soonest closing first: open, won or lost, by salesperson, stage, contact, closing period or days without change. |
| `list_orders` (List quotations and orders) | reads | Lists quotations and sales orders, the newest first: by state, customer or salesperson, or the quotations that expire by a day. |
| `list_products` (List products) | reads | Lists products with their sales price, and their stock when the Inventory app is installed. |
| `list_stages` (List stages) | reads | Lists the stages an opportunity goes through. |
| `list_users` (List users) | reads | Lists who can sign in to Odoo, with groups, last sign-in and administrator status. Portal customers are left out. |
| `mark_lost` (Mark an opportunity as lost) | changes | Takes an opportunity out of the pipeline as lost, with a reason. |
| `mark_won` (Mark an opportunity as won) | changes | Moves an opportunity to the won stage. |
| `move_opportunity` (Move an opportunity to a stage) | changes | Moves an opportunity to another stage of the pipeline. |
| `post_invoice` (Post an invoice) | changes | Confirms a draft invoice or bill, which gives it its number and puts it in the books. The customer isn't emailed. |
| `register_payment` (Record a payment) | changes | Records in the books that an invoice or a bill was paid, in full or in part. It moves no money. |
| `remove_from_group` (Remove a user from a group) | changes | Takes the rights of a group away from a person. |
| `reopen_order` (Reopen an order) | changes | Makes a canceled or confirmed order a quotation again, or an order when asked. |
| `restore_contact` (Restore a contact) | changes | Brings an archived contact back to the lists. |
| `restore_employee` (Restore an employee) | changes | Brings an archived employee back to the list. |
| `restore_opportunity` (Restore a lost opportunity) | changes | Puts a lost opportunity back in the pipeline. |
| `sales_totals` (Add up sales) | reads | Counts quotations, confirmed orders and won and lost opportunities in a period. Order value covers company currency only; it says how many are left out. |
| `send_invoice_reminder` (Send a payment reminder) | changes | Writes to the customer about an unpaid invoice, through Odoo's own email. Odoo queues the email: it doesn't say whether it arrived. |
| `turn_off_user` (Turn a user off) | changes | Stops a person from signing in to Odoo. What they made stays. |
| `turn_on_user` (Turn a user on) | changes | Lets a person sign in to Odoo again. |
| `unpost_invoice` (Make an invoice a draft again) | changes | Takes a posted invoice or bill out of the books, so it can be changed. Odoo refuses it for a closed period. |
| `update_contact` (Change a contact) | changes | Changes a contact's name, email address, phone number, job or address. Leave out what stays; an empty text clears a field. |

**Privacy defaults** on this connector's connections

- personal: `company`, `contact`, `customer`, `email`, `last_sign_in`, `login`, `manager`, `members`, `name`, `phone`, `salesperson`, `street`, `tax_number`, `to`, `zip`
- identifier: `contact_id`, `employee_id`, `group_id`, `invoice_id`, `link`, `message_id`, `opportunity_id`, `opportunity_ids`, `order_id`, `order_ids`, `payment_id`, `previous_id`, `previous_stage_id`, `product_id`, `stage_id`, `user_id`
- organisational: `active`, `admin`, `amount`, `app`, `apps`, `basic`, `billed`, `bills`, `changed`, `city`, `closing`, `contract_end`, `count`, `country`, `created`, `currency`, `date`, `department`, `due`, `expected`, `group`, `groups`, `in_stock`, `invoiced`, `invoices`, `is_company`, `is_owed`, `job`, `key`, `left`, `lost`, `member`, `next_page`, `number`, `opportunity`, `ordered`, `orders_left_out`, `orders`, `overdue`, `owed`, `owes`, `previous_reason`, `previous_stage`, `previous_state`, `previous`, `price`, `probability`, `product`, `queued`, `quotations`, `reference`, `stage`, `stages`, `state`, `to_pay`, `total`, `type`, `updated`, `valid_until`, `version`, `won_value`, `won`
- recommended preset for new connections: `hide-people`

## Tested with

- Odoo 20.0, live
- Odoo 19.0, live
- Odoo API JSON-2 API (/json/2), with fixtures, not live

The compatibility report of each release lists the results with their dates.
