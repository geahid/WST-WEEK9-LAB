-- Task 3, Test 5c: the same EXPLAIN again, now that the index exists.
-- Did type change?
USE wst_school;

EXPLAIN SELECT * FROM students WHERE email = 'ana.reyes@example.com';
