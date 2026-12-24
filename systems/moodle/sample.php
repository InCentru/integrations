<?php
// Copyright 2026 The InCentru owners
// SPDX-License-Identifier: Apache-2.0
//
// Runs inside the Moodle container: turns web services on, makes the two tokens and the sample data,
// and prints their ids as MOODLE_* lines.
define('CLI_SCRIPT', true);
require('/var/www/html/config.php');
require_once($CFG->libdir . '/testing/generator/lib.php');
require_once($CFG->dirroot . '/webservice/lib.php');
require_once($CFG->dirroot . '/cohort/lib.php');
require_once($CFG->dirroot . '/mod/assign/locallib.php');
\core\session\manager::set_user(get_admin());
$CFG->noemailever = true;
set_config('noemailever', 1);
set_config('enablewebservices', 1);
set_config('webserviceprotocols', 'rest');
set_config('enablemobilewebservice', 1);
$out = fn($name, $value) => print("MOODLE_$name=$value\n");
$system = context_system::instance();
$day = 86400;

$functions = ['core_webservice_get_site_info', 'core_user_get_users', 'core_user_get_users_by_field',
    'core_user_create_users', 'core_user_update_users', 'core_course_get_courses_by_field',
    'core_course_search_courses', 'core_course_get_categories', 'core_course_create_courses',
    'core_course_update_courses', 'core_course_duplicate_course', 'core_course_delete_courses',
    'core_enrol_get_enrolled_users', 'core_enrol_get_users_courses', 'enrol_manual_enrol_users',
    'enrol_manual_unenrol_users', 'core_user_get_course_user_profiles', 'core_cohort_get_cohorts',
    'core_cohort_get_cohort_members',
    'core_cohort_add_cohort_members', 'core_cohort_delete_cohort_members', 'mod_assign_get_assignments',
    'mod_assign_get_submission_status', 'mod_assign_list_participants',
    'mod_quiz_get_quizzes_by_courses', 'mod_forum_get_forums_by_courses',
    'mod_forum_get_forum_discussions', 'mod_forum_add_discussion', 'mod_forum_delete_post',
    'gradereport_user_get_grade_items', 'core_message_send_instant_messages',
    'core_message_delete_message_for_all_users'];
$webservice = new webservice();
$service = $webservice->add_external_service((object) ['name' => 'incentru', 'shortname' => 'incentru',
    'enabled' => 1, 'restrictedusers' => 1, 'downloadfiles' => 0, 'uploadfiles' => 0]);
foreach ($functions as $function) {
    $webservice->add_external_function_to_service($function, $service);
}
$mobile = $DB->get_record('external_services', ['shortname' => 'moodle_mobile_app'], '*', MUST_EXIST);
$DB->set_field('external_services', 'enabled', 1, ['id' => $mobile->id]);

$gen = new testing_data_generator();
$person = fn($first, $last, $more = []) => $gen->create_user(['username' => strtolower("$first.$last"),
    'firstname' => $first, 'lastname' => $last, 'email' => strtolower("$first.$last") . '@example.org'] + $more);
$worker = $person('Integration', 'User');
$manager = $DB->get_field('role', 'id', ['shortname' => 'manager'], MUST_EXIST);
role_assign($manager, $worker->id, $system);
assign_capability('webservice/rest:use', CAP_ALLOW, $CFG->defaultuserroleid, $system, true);
$webservice->add_ws_authorised_user((object) ['externalserviceid' => $service, 'userid' => $worker->id]);
accesslib_clear_all_caches(true);
$ada = $person('Ada', 'Teacher');
$token = fn($service, $user) => \core_external\util::generate_token(EXTERNAL_TOKEN_PERMANENT,
    $DB->get_record('external_services', ['id' => $service], '*', MUST_EXIST), $user->id, $system);
$out('TOKEN', $token($service, $worker));
$out('MOBILE_TOKEN', $token($mobile->id, $ada));

$category = $gen->create_category(['name' => 'Science', 'idnumber' => 'SCI']);
$biology = $gen->create_course(['fullname' => 'Biology 1', 'shortname' => 'BIO1', 'category' => $category->id,
    'startdate' => time() - 60 * $day, 'enddate' => time() + 120 * $day]);
$chemistry = $gen->create_course(['fullname' => 'Chemistry 1', 'shortname' => 'CHEM1', 'category' => $category->id,
    'startdate' => time() - 200 * $day, 'enddate' => time() - 20 * $day]);
$ben = $person('Ben', 'Student', ['department' => 'Year 9']);
$cleo = $person('Cleo', 'Student', ['department' => 'Year 9']);
$dan = $person('Dan', 'Student');
$eve = $person('Eve', 'Example');
$gen->enrol_user($ada->id, $biology->id, 'editingteacher');
$gen->enrol_user($ada->id, $chemistry->id, 'editingteacher');
foreach ([$ben, $cleo, $dan] as $student) {
    $gen->enrol_user($student->id, $biology->id, 'student');
}
$opened = function ($user, $days) use ($DB, $day, $biology) {
    $time = time() - $days * $day;
    $DB->update_record('user', (object) ['id' => $user->id, 'firstaccess' => $time, 'lastaccess' => $time]);
    $DB->insert_record('user_lastaccess', (object) ['userid' => $user->id, 'courseid' => $biology->id, 'timeaccess' => $time]);
};
$opened($ada, 1);
$opened($ben, 2);
$opened($cleo, 40);
$DB->set_field('user', 'timecreated', time() - 100 * $day, ['id' => $dan->id]);

$essay = $gen->create_module('assign', ['course' => $biology->id, 'name' => 'Essay on cells',
    'duedate' => time() + 5 * $day, 'assignsubmission_onlinetext_enabled' => 1, 'submissiondrafts' => 0]);
$quiz = $gen->create_module('quiz', ['course' => $biology->id, 'name' => 'Quiz on plants', 'timeclose' => time() + 9 * $day]);
$news = $gen->create_module('forum', ['course' => $biology->id, 'name' => 'Announcements', 'type' => 'news']);
$gen->get_plugin_generator('mod_assign')->create_submission(['cmid' => $essay->cmid, 'userid' => $ben->id,
    'status' => ASSIGN_SUBMISSION_STATUS_SUBMITTED, 'onlinetext' => 'Cells are small.']);
\core\session\manager::set_user(get_admin());
$gen->get_plugin_generator('mod_forum')->create_discussion(['course' => $biology->id, 'forum' => $news->id,
    'userid' => $ada->id, 'name' => 'Welcome', 'message' => '<p>Welcome to Biology 1.</p>']);
[$course, $cm] = get_course_and_cm_from_cmid($essay->cmid, 'assign');
$assign = new assign(context_module::instance($cm->id), $cm, $course);
$grade = $assign->get_user_grade($cleo->id, true);
$grade->grade = 80;
$grade->grader = $ada->id;
$assign->update_grade($grade);
$cohort = cohort_add_cohort((object) ['name' => 'Year 9', 'idnumber' => 'Y9', 'contextid' => $system->id]);
cohort_add_member($cohort, $ben->id);
cohort_add_member($cohort, $cleo->id);

$out('ADA_ID', $ada->id);
$out('BEN_ID', $ben->id);
$out('CLEO_ID', $cleo->id);
$out('DAN_ID', $dan->id);
$out('EVE_ID', $eve->id);
$out('WORKER_ID', $worker->id);
$out('CATEGORY_ID', $category->id);
$out('BIO_ID', $biology->id);
$out('CHEM_ID', $chemistry->id);
$out('ESSAY_ID', $essay->id);
$out('QUIZ_ID', $quiz->id);
$out('COHORT_ID', $cohort);
