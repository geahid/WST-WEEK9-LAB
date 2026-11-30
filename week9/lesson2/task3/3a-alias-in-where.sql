-- Task 3, Test 3a: using a SELECT alias in WHERE.
-- This is SUPPOSED to fail. Record the exact error.
USE wst_school;

SELECT code, units * 3 AS hours
FROM subjects
WHERE hours > 6;
