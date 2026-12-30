# Changelog

## 1.10.0

- Start from a script recognises an old script that works with HubSpot.
- Needs incentru 0.5.0 or later.

## 1.9.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.8.1

- Counting deals works with 1,000 won deals. It failed with "cost limit exceeded" from about 700.

## 1.8.0

- The words of the connection check show in Romanian.
- The connection check shows names next to the title instead of inside it.

## 1.7.0

- Contacts are marked as people outside your organisation, so they are not counted among those who have access.

## 1.6.0

- With 10,000 or more contacts, companies or deals, the ones HubSpot leaves out of its list are no longer noted as removed.
- Needs an incentru release that reads declarative language 15.

## 1.5.1

- Change a contact's details: tick the details to empty instead of writing their codes.

## 1.5.0

- The connection check names the scope the key lacks for companies, deals, owners and forms.
- The setup says what each scope is for.

## 1.4.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the contact, the company or the deal in a form from a list instead of typing its id.

## 1.3.0

- All eight tasks now run without an AI tool: find a contact, deals closing this month, deals nobody has touched, move a deal to the next stage, log a call as a note, new form submissions, update a contact and a company's deals. Each change is shown first and can be undone.
- Moving a deal to the next stage never marks it won or lost by itself: name that stage to do so.
- The reports have a section for HubSpot: deals created, won and lost, what the won ones are worth, deals open now and those closing this month.
- "Find deals" can list the deals closing this month and those nobody has changed for some days.
- "Update a contact" can empty a detail.
- A note incentru added can be taken back. New actions: delete a note, and count deals.

## 1.2.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.1.0

- Watches for routines: forms filled in since yesterday.
- List form submissions reads every form when no form is given: the newest 50 submissions of each, with the form each came from.

## 1.0.0

- Finds contacts and companies and shows one with its deals; adds, changes and archives contacts.
- Finds deals by stage, owner, closing date, company or how long nobody has touched them, shows one with its contacts, and moves a deal to another stage of its pipeline.
- Lists the deal pipelines and their stages, and the owners.
- Adds a note to a contact, a company or a deal.
- Lists your forms and what people sent through them.
- Connects with a HubSpot service key that has only the scopes incentru needs. The access token of a private app made earlier works too.
- incentru can list your HubSpot contacts, companies and deals on this computer, so you can find them and see what changed.
