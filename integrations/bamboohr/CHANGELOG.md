# Changelog

## 1.13.0

- Start from a script recognises an old script that works with BambooHR.
- Needs incentru 0.5.0 or later.

## 1.12.1

- Starters and leavers are listed from up to 10,000 employees. It failed with "cost limit exceeded" when many started or left in the period. From about 650 rows this also needs an incentru newer than 0.4.2.

## 1.12.0

- When the key may not see someone's status, whether they are inactive is left out instead of shown as no.

## 1.11.0

- People who have started leave "New starters" without being noted as removed.
- Needs an incentru release that reads declarative language 15.

## 1.10.0

- New check: someone is about to start. It can prepare "Someone is joining" for their first day.
- incentru lists the people who start today or later as "New starters".
- List people about to start.
- Needs an incentru release that reads declarative language 11.

## 1.9.0

- Every form has short labels and plain help, in English and Romanian.
- Pick the person in a form from a list instead of typing their id or email.

## 1.8.0

- Every task now runs without an AI tool: see who joined or left since a day, list the people in a department, look up a colleague, and see who is out.
- "See who is out" can cover a number of days from today.
- The check for people who are leaving leads to the task that lists who joined or left.

## 1.7.0

- Watch summaries put the count last, so they read right for one as well as for many.

## 1.6.0

- Find lists time off requests, with the kind of leave, the dates, the amount and whether each is approved, on the employee's page. A key whose user may not see time off is still indexed for employees.

## 1.5.0

- A watch for routines: people who are marked as leaving, because a termination date was set or their status became Inactive.
- Lists everyone in BambooHR, those who left included, with their status and the day they leave. The index now uses this list, so it also knows who has left and when someone leaves.
- Needs an incentru release that reads declarative language 7.

## 1.4.0

- Shows who is out between two days, with approved time off only, and the company holidays then.
- Lists the people who started and those who left between two days, and says how many had a hire or termination date the key may not see.

## 1.3.0

- incentru can now list your BambooHR employees on this computer, so you can find them and see what changed. Adds "List time off", to see who is away and when. Needs an incentru release that reads declarative language 5.

## 1.2.0

- Shows its text in Romanian when the Client is set to Romanian.

## 1.1.0

- Offers ready-made requests to start from, such as "See who joined or left this month" and "List the people in a department".

## 1.0.3

- New connections start with the recommended privacy, Hide people: your AI works with placeholders instead of people's names, email addresses, logins and what they wrote.

## 1.0.2

- Says in one plain sentence what an AI can do with BambooHR.

## 1.0.1

- The connection form explains each setting in plain words and says where to find it in BambooHR.
- When the connection test fails, it says what went wrong and what to change in BambooHR.
- Optional settings show their usual value.

## 1.0.0

First release.
