# Moodle

Look after a Moodle site: people, cohorts, courses, enrolments, deadlines, grades, messages and announcements.

- **Two ways to set it up:** a token for Moodle's own mobile service is quick to make, and reads
  courses, deadlines and grades, and sends messages and announcements. A service of your own, with
  the functions listed in the setup, also manages people, cohorts, courses and enrolments. The
  connection test names the functions the token's service lacks.
- **Copies:** a copy of a course has its activities, but not its people or their work, and stays
  hidden until you show it.
- **Enrolments:** Moodle doesn't say when an enrolment ends. Undoing "Unenrol a person" enrols them
  again with no end date. Enrolling somebody who is in a course already, with another role or with an
  enrolment that ended, sets their enrolment by hand to the end you give, or to none.
- **Large sites:** Moodle returns all its people in one answer, and incentru reads answers up to
  4 MiB, about 6,500 people. Above that, listing and counting people stops with "the response is
  larger than 4194304 bytes". Finding one person and the course actions still work.
- **Announcements** are emailed by Moodle, usually about half an hour after they are posted.
- **Administrators:** Moodle doesn't say who the site administrators are, so people are listed
  without it.

## Someone is joining

The new account gets a first password, which Moodle asks the person to change when they first sign in. It joins the cohorts of the
colleague you pick and is enrolled in the courses of the colleague that have not ended, with the same roles. The role of manager in
a course is given only when you tick that step. Roles for the whole site are not copied.

To read the colleague's roles, the service of the token needs the function `core_user_get_course_user_profiles`. Without it the
account is still made and added to the cohorts, and the courses are left out.

Undoing it takes the person out of the courses and cohorts and turns the account off; Moodle keeps it, so the username and the
address stay in use.

## Someone changes team

Pick the person and a colleague from their new team. They
leave the cohorts the colleague is not in and join the ones the colleague is in. Courses that follow a cohort enrol
and unenrol by themselves. Courses the person was enrolled in one by one stay as they are.

Moodle doesn't say which cohorts a plugin fills, such as one that copies groups from a directory. The plugin may put back what this
task changes in them: turn off the step, or change the directory instead.

<!-- generated below: do not edit -->

<a id="moodle"></a>

## Reference

Look after a Moodle site: people, cohorts, courses, enrolments, deadlines, grades, messages and announcements.

Key `moodle`, declarative module, version 1.4.0, published by incentru. Capabilities: test.

**Setup**

1. The short way reads courses, deadlines and grades, and sends messages and announcements: under Site administration → Mobile app → Mobile settings, turn on Enable web services for mobile devices. Then create a token for a teacher, with the service Moodle mobile web service, and go to the last step.
2. The full way also manages people, cohorts, courses and enrolments. Under Site administration → General → Advanced features, turn on Enable web services. Under Server → Web services → Manage protocols, turn on REST.
3. Under Server → Web services → External services, add a service called incentru, tick Enabled and save. Then choose Functions, and add: core_webservice_get_site_info, core_user_get_users_by_field, core_course_search_courses, core_course_get_courses_by_field, core_enrol_get_enrolled_users, core_enrol_get_users_courses, mod_assign_get_assignments, mod_assign_list_participants, mod_quiz_get_quizzes_by_courses, gradereport_user_get_grade_items, mod_forum_get_forums_by_courses, mod_forum_get_forum_discussions, core_message_send_instant_messages, core_message_delete_message_for_all_users, mod_forum_add_discussion, mod_forum_delete_post, core_user_get_users, core_user_create_users, core_user_update_users, core_cohort_get_cohorts, core_cohort_get_cohort_members, core_cohort_add_cohort_members, core_cohort_delete_cohort_members, core_course_get_categories, core_course_create_courses, core_course_update_courses, core_course_duplicate_course, core_course_delete_courses, enrol_manual_enrol_users, enrol_manual_unenrol_users, core_user_get_course_user_profiles.
4. Make a user for incentru and give it the system role Manager, under Users → Permissions → Assign system roles. Under Define roles, allow the Manager role the right webservice/rest:use.
5. Under Server → Web services → Manage tokens, choose Create token, choose the user and the service, and clear Valid until, or the token ends after 30 days. Copy the token straight away, because Moodle shows it only once, and paste it here with the address of your site.

**Connection fields**

| Field | Type | | What it is |
|---|---|---|---|
| `base_url` (Site address) | url | required | The address you open Moodle at. |
| `token` (Token) | string | required, secret | A web service token of a Moodle user. incentru sees and changes only what that user and the service allow. |
| `timeout_s` (Timeout (seconds)) | integer | advanced | How long to wait for an answer before giving up, in seconds. |
| `verify_tls` (Verify TLS certificate) | boolean | advanced | Leave on. Turn off only for a test system that uses a certificate it made itself. |
| `ca_cert` (CA certificate) | text | advanced | A PEM certificate authority to trust, for a server whose certificate a private authority signed. Empty uses the system authorities. |

**Actions**

| Action | | What it does |
|---|---|---|
| `add_to_cohort` (Add a person to a cohort) | changes | Puts a person in a cohort. Courses that follow the cohort enrol them by themselves. |
| `assignment_status` (See who handed in an assignment) | reads | Lists the students of an assignment, with who handed it in and whose work waits for a grade. |
| `check_login` (Check if a username is free) | reads | Says whether somebody already has this username or email address: username, email, or nothing when both are free. Counts people whose account is turned off. |
| `cohort_people` (List the people in a cohort) | reads | Lists who is in a cohort, up to 500 people. |
| `copy_course` (Copy a course) | changes | Copies a course with its activities, without people or their work. The copy stays hidden until you show it. A big course can take minutes. |
| `course_grades` (See the grades of a course) | reads | Shows the grades in a course: of one person, or of the students, some at a time. |
| `course_people` (List the people in a course) | reads | Lists who is in a course, with roles and when they last opened it; can list only those who never did, or not for some days. |
| `create_course` (Create a course) | changes | Makes a new, empty course. Students see it once you show it. |
| `create_person` (Create a person) | changes | Adds a person who can sign in to Moodle. Moodle makes a password and emails it to them. |
| `delete_announcement` (Delete an announcement) | changes | Deletes an announcement of a course and the replies to it. Other forum posts are refused. |
| `delete_empty_course` (Delete a course nobody is in) | changes | Deletes a course with everything in it, only when nobody is in it. This can't be undone. |
| `delete_message` (Delete a message) | changes | Deletes a message the token's user sent, for everybody in the conversation. |
| `enrol` (Enrol a person in a course) | changes | Puts a person in a course with a role. If already active with it, nothing changes; else their manual enrolment gets this end date. Moodle may message them. |
| `enrol_cohort` (Enrol the people of a cohort in a course) | changes | Puts everybody who is in a cohort now in a course, up to 500 people. People who join the cohort later are not added. |
| `find_person` (Find a person) | reads | Finds one person by username, email address or id, with when they last signed in. |
| `get_cohort_member` (See if someone is in a cohort) | reads | Says whether a person is in a cohort, with the names of both. |
| `get_course` (Read a course) | reads | Shows one course, by its short name or id. |
| `hide_course` (Hide a course) | changes | Hides a course from students. Its work and grades stay. |
| `hide_finished_courses` (Hide finished courses) | changes | Hides from students every course that is past its end date, up to 200 at a time. Work and grades stay. |
| `join_cohorts` (Add a person to several cohorts) | changes | Puts a person in several cohorts at once. |
| `leave_cohorts` (Remove a person from every cohort) | changes | Takes a person out of every cohort they are in. |
| `list_announcements` (List announcements) | reads | Lists the announcements in a course, the newest first. |
| `list_cohorts` (List cohorts) | reads | Lists the cohorts, which are groups of people across the site, with the ids of who is in each. |
| `list_courses` (List courses) | reads | Lists the courses: all, those students can see, hidden ones, or those past their end date that students can still see. |
| `list_deadlines` (List deadlines) | reads | Lists assignments that are due and quizzes that close, the first one first, in one course or in all of them. |
| `list_people` (List people) | reads | Lists the people with a Moodle account and when they last signed in: all, on, turned off or never signed in. |
| `person_courses` (List the courses of a person) | reads | Lists the courses a person is in, with when they last opened each one. |
| `person_roles` (See the roles of a person in a course) | reads | Shows which roles a person has in one course, such as student or teacher; none when they are not in it. Needs the function core_user_get_course_user_profiles in the service of the token. |
| `post_announcement` (Post an announcement) | changes | Posts an announcement in a course. Everybody in the course can read it, and Moodle emails it to them, usually about half an hour later. |
| `remove_from_cohort` (Remove a person from a cohort) | changes | Takes a person out of a cohort. Courses that follow the cohort may unenrol them by themselves. |
| `send_message` (Send a message) | changes | Sends a person a message in Moodle, from the token's user. Moodle may email it too, if the person chose so. |
| `set_course_end` (Set when a course ends) | changes | Changes the end date of a course, or takes it away. Moodle doesn't hide a course when it ends. |
| `show_course` (Show a course) | changes | Lets students see a course. |
| `show_courses` (Show several courses) | changes | Lets students see several courses again. |
| `site_totals` (Add up people and courses) | reads | Counts the people in Moodle, how many were last seen in a period, how many never signed in, and the courses. |
| `turn_off_person` (Turn a person's account off) | changes | Stops a person from signing in to Moodle. Their courses, work and grades stay. The account of the token is refused. |
| `turn_on_person` (Turn a person's account on) | changes | Lets a person sign in to Moodle again. |
| `unenrol` (Unenrol a person from a course) | changes | Takes a person out of a course. |
| `unenrol_people` (Unenrol several people from a course) | changes | Takes several people out of a course at once. Those whom another way of enrolling keeps in the course are listed as still enrolled. |
| `work_to_grade` (List work to grade) | reads | Lists the assignments with work that waits for a grade, in one course or in all of them. It looks at up to 100 assignments. |

**Privacy defaults** on this connector's connections

- personal: `author`, `department`, `email`, `first_sign_in`, `grade`, `grades`, `last_opened`, `last_sign_in`, `login`, `members`, `name`, `people`, `percent`, `subject`, `text`, `total_percent`, `total`, `username`
- identifier: `announcement_id`, `assignment_id`, `cohort_id`, `cohort_ids`, `course_id`, `course_ids`, `deadline_id`, `link`, `member_ids`, `message_id`, `new_ids`, `person_id`, `person_ids`, `role_id`, `short_name`
- organisational: `active`, `announcements`, `assignment`, `assignments`, `category`, `changed`, `cohort`, `cohorts`, `count`, `course`, `courses`, `created`, `deadlines`, `deleted`, `due`, `end`, `ended`, `finished`, `id_number`, `item`, `kind`, `member`, `more`, `must_change`, `never`, `next_page`, `off`, `past`, `posted`, `previous_end`, `previous_role`, `role`, `roles`, `seen`, `sent`, `start`, `state`, `still_enrolled`, `submitted`, `taken`, `to_grade`, `unread`, `updated`, `visible`, `was_in_course`, `why`
- recommended preset for new connections: `hide-people`

## Tested with

- Moodle 5.3.2, live
- Moodle 5.2.6, live
- Moodle API Web services (REST protocol), with fixtures, not live

The compatibility report of each release lists the results with their dates.
