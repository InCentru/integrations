# Changelog

## 1.6.0

- Start from a script recognises an old script that works with Odoo.
- Needs incentru 0.5.0 or later.

## 1.5.0

- Invoices can be picked from the list when you confirm one, take one back to draft or record a payment. Type the number for a bill.

## 1.4.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.3.0

- Joins "Someone changes team": takes a person out of the groups the colleague in their new team is not in, and adds them to that colleague's groups. Groups with administrator rights are given only when you tick them, and the kind of user, such as internal user, never changes.
- List groups returns every group, also when there are more than 500.
- Before a group change, incentru shows the name of the group and whether the person has it.
- See if someone is in a group.
- Needs an incentru release that reads declarative language 15.

## 1.2.0

- Joins "Someone is joining": makes the user with a first password, adds it to the groups of a colleague, and adds an employee record in the same department when the Employees app is there. Groups that give administrator rights are added only when ticked.
- Add an employee.
- Create a user with a first password.
- The list of groups says which ones give administrator rights.
- incentru recognises an Odoo server, version 19 or later, from its address.
- Needs an incentru release that reads declarative language 13.

## 1.1.0

- Every form has plain help under each input, in English and Romanian.
- Choices such as which contacts, orders, invoices or opportunities to list show as names.
- Days are picked from a calendar.
- Pick contacts, employees and the invoice to send a reminder for from a list, and pick the
  opportunities and quotations to hand over instead of typing their numbers.

## 1.0.0

- The first release: contacts, quotations and orders, invoices and payments, opportunities,
  employees, users and groups in Odoo 19 and 20.
- Jobs that run without an AI tool: find overdue invoices and what a customer owes, record a payment,
  see the quotations that wait and confirm one, see which opportunities close soon or were left
  alone, add a contact, and look up a colleague.
- Joins "Someone is leaving" and the ready-made reports, and has watches for routines.
