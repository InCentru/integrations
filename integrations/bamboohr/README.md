# BambooHR

Look up employees, see who joined, left or changed since a date, and see who is out.

<!-- generated below: do not edit -->

<a id="bamboohr"></a>

## Reference

Look up employees, see who joined, left or changed since a date, and see who is out.

Key `bamboohr`, declarative module, version 1.12.0, published by incentru. Capabilities: test.

**Setup**

1. Sign in to BambooHR as the user incentru should act as, or make a user for it first.
2. Check that user's access level can see the employee fields the actions read, hire and termination dates included, and, to list time off, everyone's time off requests. A key can see only what its user can see.
3. Click your name in the lower left corner, choose API Keys and add a new key. Copy it.
4. Paste your company domain and the key here.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `company_domain` (Company domain) | string | required | The first part of your BambooHR address, before .bamboohr.com. |
| `api_key` (API key) | string | required, secret | A key that lets incentru act as one BambooHR user, with the same access that user has. |
| `base_url` (API address) | url | advanced | Only when BambooHR gives your company another API address. Leave as it is otherwise. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |

**Actions**

| Action | | What it does |
|---|---|---|
| `changed_employees` (List changed employees) | reads | Lists the employees added, changed or deleted since a time. |
| `find_employee_by_email` (Find an employee by email) | reads | Finds the employee whose work email is the one given. |
| `get_employee` (Get an employee) | reads | Reads one employee's record: names, contact, job, status and dates. |
| `list_employees` (List employees) | reads | Lists the employees in the company directory, with their job title, department and supervisor. |
| `list_people` (List people) | reads | Lists everyone, leavers included, with status (Active or Inactive), work email, job title, department and any leaving date. |
| `list_time_off` (List time off) | reads | Lists the time off requests that fall between two dates, with who asked, the kind of leave, the dates and whether it is approved. |
| `starters_and_leavers` (List starters and leavers) | reads | Lists who is hired or leaves between two days. Reads up to 10000 employees and says if some were left out; counts the dates the key can't see. |
| `upcoming_starters` (List people about to start) | reads | Lists who starts today or later, with their first day, job title and department. Counts the people whose first day the key can't see. |
| `whos_out` (See who is out) | reads | Lists approved time off and company holidays between two days, ignoring saved calendar filters. Requests not yet approved are in the time off list. |

**Privacy defaults** on this connector's connections

- personal: `amount`, `created`, `date`, `display_name`, `employee_name`, `employment_status`, `end`, `first_day`, `first_name`, `hire_date`, `job_title`, `last_name`, `leaving_on`, `location`, `mobile_phone`, `name`, `preferred_name`, `start`, `supervisor_email`, `supervisor`, `termination_date`, `work_email`
- identifier: `employee_id`, `employee_number`, `request_id`, `supervisor_id`
- organisational: `action`, `count`, `department`, `found`, `hidden`, `holiday`, `last_changed`, `latest`, `more`, `status`, `type`, `unit`
- recommended preset for new connections: `hide-people`

## Tested with

- BambooHR API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
