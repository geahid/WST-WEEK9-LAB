-- Task 3, Test 5a: EXPLAIN before any index on email.
-- Note the type, key and rows columns. To repeat this test later, run
-- setup.sql again first; it removes the index.
USE wst_school;

EXPLAIN SELECT * FROM students WHERE email = 'ana.reyes@example.com';
