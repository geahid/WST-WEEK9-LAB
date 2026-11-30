-- Task 3, Test 4b: the same query with the strict rule switched on.
-- This is SUPPOSED to fail. Record the exact error.
USE wst_school;

SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

SELECT subject_id, student_id, COUNT(*) AS enrolled
FROM enrolments
GROUP BY subject_id;
