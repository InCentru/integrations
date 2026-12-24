# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
"""Adds the sample data start.sh describes, and prints what the tests need. Runs in `odoo shell`."""
import datetime

today = datetime.date.today()


def day(n):
    return (today + datetime.timedelta(days=n)).isoformat()


def out(name, value):
    print(f"ODOO_{name}={value}")


def key(user):
    own = env(user=user.id, su=False)
    until = datetime.datetime.now() + datetime.timedelta(days=30)
    return own["res.users.apikeys"].sudo()._generate("rpc", "incentru", until)


def ref(name):
    return env.ref(name).id


quiet = {"no_reset_password": True, "mail_create_nolog": True, "tracking_disable": True}
ada = env.ref("base.user_admin")
ada.write({"name": "Ada Admin", "login": "ada.admin@example.org", "email": "ada.admin@example.org",
           "group_ids": [(4, ref("sales_team.group_sale_manager")), (4, ref("account.group_account_manager")),
                         (4, ref("hr.group_hr_manager"))]})
Users = env["res.users"].with_context(**quiet)
ben = Users.create({"name": "Ben Sample", "login": "ben.sample@example.org", "email": "ben.sample@example.org",
                    "group_ids": [(4, ref("base.group_user")), (4, ref("sales_team.group_sale_salesman_all_leads"))]})
cleo = Users.create({"name": "Cleo Sample", "login": "cleo.sample@example.org", "email": "cleo.sample@example.org",
                     "group_ids": [(4, ref("base.group_user")), (4, ref("sales_team.group_sale_salesman_all_leads"))]})
org = env["res.partner"].create({"name": "Example Org", "email": "info@example.org", "customer_rank": 1})
org.is_company = True  # some versions work it out when a contact is created, whatever is given
ann = env["res.partner"].create({"name": "Ann Example", "parent_id": org.id, "email": "ann.example@example.org",
                                 "phone": "+1 555 0100", "function": "Buyer"})
product = env["product.product"].create({"name": "Example Widget", "list_price": 100, "default_code": "W1", "type": "consu",
                                         "taxes_id": [(6, 0, [])]})
Lead = env["crm.lead"].with_context(**quiet)
closing = Lead.create({"name": "Widget rollout", "type": "opportunity", "partner_id": org.id, "user_id": ben.id,
                       "expected_revenue": 5000, "date_deadline": day(0)})
idle = Lead.create({"name": "Forgotten renewal", "type": "opportunity", "partner_id": org.id, "user_id": ben.id,
                    "expected_revenue": 1200})
quote = env["sale.order"].with_context(**quiet).create({
    "partner_id": org.id, "user_id": ben.id, "validity_date": day(3),
    "order_line": [(0, 0, {"product_id": product.id, "product_uom_qty": 3})]})


def move(kind, days, due, amount, **more):
    values = {"move_type": kind, "partner_id": org.id,
              "invoice_line_ids": [(0, 0, {"name": "Example Widget", "quantity": 1, "price_unit": amount, "tax_ids": [(6, 0, [])]})]}
    if days is not None:
        values.update(invoice_date=day(days), invoice_date_due=day(due))
    return env["account.move"].create({**values, **more})


overdue = move("out_invoice", -60, -30, 200)
overdue.action_post()
draft = move("out_invoice", None, None, 50)
credit = move("out_refund", -50, -20, 30)
credit.action_post()
bill = move("in_invoice", -10, 20, 70, ref="BILL-1")
bill.action_post()
department = env["hr.department"].create({"name": "Operations"})
boss = env["hr.employee"].create({"name": "Morgan Example", "department_id": department.id, "work_email": "morgan.example@example.org"})
employee = env["hr.employee"].create({"name": "Ben Sample", "user_id": ben.id, "department_id": department.id,
                                      "parent_id": boss.id, "work_email": "ben.sample@example.org", "job_title": "Salesperson",
                                      "contract_date_start": day(-300), "contract_date_end": day(20)})
Lead.create({"name": "Website question", "type": "lead", "user_id": ben.id})
env.flush_all()
then = datetime.datetime.now() - datetime.timedelta(days=60)
env.cr.execute("UPDATE crm_lead SET write_date = %s, create_date = %s, date_last_stage_update = %s WHERE id = %s",
               (then, then, then, idle.id))
keys = key(ada), key(ben)
env.cr.commit()
out("KEY", keys[0])
out("ADMIN_GROUP_ID", ref("base.group_system"))
out("SALES_KEY", keys[1])
for label, record in {"ADA": ada, "BEN": ben, "ORG": org, "ANN": ann, "PRODUCT": product, "CLOSING": closing, "IDLE": idle,
                      "QUOTE": quote, "OVERDUE": overdue, "DRAFT": draft, "CREDIT": credit, "BILL": bill, "EMPLOYEE": employee, "CLEO": cleo}.items():
    out(f"{label}_ID", record.id)
