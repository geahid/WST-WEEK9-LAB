-- Task 3, Test 4a: GROUP BY with an extra non-aggregated column (student_id).
-- Some servers run this without complaint. If yours already shows an error
-- here, your server has the strict rule on by default: record that error and
-- skip 4b.
USE wst_school;

SELECT subject_id, student_id, COUNT(*) AS enrolled
FROM enrolments
GROUP BY subject_id;
