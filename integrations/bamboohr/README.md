# BambooHR

Employees in BambooHR: the directory, one employee, and who changed since a date.

<!-- generated below: do not edit -->

<a id="bamboohr"></a>

## Reference

Employees in BambooHR: the directory, one employee, and who changed since a date.

Key `bamboohr`, declarative module, version 1.0.0, published by incentru. Capabilities: test.

**Setup**

1. Create a BambooHR user for incentru, or use an existing one, with an access level that can see the employee fields the actions read.
2. Signed in as that user, open the account menu, choose API Keys and add a key.
3. Give the company domain and the key in the connection.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `company_domain` (Company domain) | string | required | The name in your BambooHR address: example for example.bamboohr.com. |
| `api_key` (API key) | string | required, secret | An API key of the BambooHR user incentru acts as, made under the account menu, API Keys. |
| `base_url` (API address) | url | advanced | Only when BambooHR gives your company another API address; https://api.bamboohr.com when empty. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long a request may take before it fails; 30 when empty. |

**Actions**

| Action | | What it does |
|---|---|---|
| `changed_employees` (List changed employees) | reads | Lists the employees added, changed or deleted since a time. |
| `find_employee_by_email` (Find an employee by email) | reads | Finds the employee whose work email is the one given. |
| `get_employee` (Get an employee) | reads | Reads one employee's record: names, contact, job, status and dates. |
| `list_employees` (List employees) | reads | Lists the employees in the company directory, with their job title, department and supervisor. |

**Privacy defaults** on this connector's connections

- personal: `display_name`, `employment_status`, `first_name`, `hire_date`, `job_title`, `last_name`, `location`, `mobile_phone`, `preferred_name`, `supervisor_email`, `supervisor`, `termination_date`, `work_email`
- identifier: `employee_id`, `employee_number`, `supervisor_id`
- organisational: `action`, `found`, `last_changed`, `latest`

## Tested with

- BambooHR API REST v1, with fixtures, not live

The compatibility report of each release lists the results with their dates.
