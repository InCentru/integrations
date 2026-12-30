# Changelog

## 1.8.0

- Start from a script recognises an old script that works with Moodle.
- Needs incentru 0.5.0 or later.

## 1.7.0

- A task that goes through a list counts what this integration adds as made, not as changed.
- Needs incentru 0.5.0 or later.

## 1.6.0

- The words of the connection check show in Romanian.
- The connection check lists what is missing next to the title, and its fixes are whole sentences.

## 1.5.0

- When Moodle doesn't say whether someone is suspended, that is left out instead of shown as no.

## 1.4.0

- Joins "Someone changes team": takes a person out of the cohorts the colleague in their new team is not in, and adds them to that colleague's cohorts. Administrator cohorts are added only when you tick them.
- Before a cohort change, incentru shows the name of the cohort and whether the person is in it.
- See if someone is in a cohort.
- Needs an incentru release that reads declarative language 15.

## 1.3.0

- Joins "Someone is joining": makes the account with a first password that Moodle asks the person to change, adds it to the cohorts of a colleague and enrols it in the same running courses with the same roles. The role of manager is given only when ticked. Reading the roles needs the function `core_user_get_course_user_profiles` in the service of the token.
- Check if a username is free, and see the roles of a person in a course.
- Create a person with a first password.
- The courses of a person say which ones have ended.
- incentru recognises a Moodle site from its address.
- Needs an incentru release that reads declarative language 13.

## 1.2.0

- The link opens Moodle's form for a new token.

## 1.1.0

- Every form has plain help under each input, in English and Romanian.
- Choices such as which people or courses to list show as names.
- Days are picked from a calendar.
- Pick courses in a form from a list instead of typing their short names, and pick several cohorts or
  people at once instead of typing their numbers.

## 1.0.0

- The first release: people, cohorts, courses, enrolments, deadlines, grades, messages and
  announcements in Moodle 5.2 and 5.3.
- Jobs that run without an AI tool: find people who never signed in and students who stopped coming,
  see what is due soon and what waits for a grade, enrol a person or a whole cohort, hide finished
  courses, copy a course for a new year, post an announcement, and add a person.
- Joins "Someone is leaving" and the ready-made reports, and has watches for routines.
