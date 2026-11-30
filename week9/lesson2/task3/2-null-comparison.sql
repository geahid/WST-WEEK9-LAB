-- Task 3, Test 2: WHERE grade = NULL versus WHERE grade IS NULL.
-- Runs with no error. Compare the two counts.
USE wst_school;

SELECT (SELECT COUNT(*) FROM enrolments WHERE grade = NULL)  AS using_equals,
       (SELECT COUNT(*) FROM enrolments WHERE grade IS NULL) AS using_is_null;
