-- Task 3, Test 1: a join with the ON clause removed.
-- Runs with no error. Compare the two numbers.
USE wst_school;

SELECT (SELECT COUNT(*) FROM students JOIN enrolments) AS rows_returned,
       (SELECT COUNT(*) FROM students) * (SELECT COUNT(*) FROM enrolments) AS product_of_tables;
