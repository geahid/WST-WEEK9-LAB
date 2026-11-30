-- Task 3, Test 3b: the two fixes for Test 3a, shown side by side.
-- Fix 1 repeats the expression in WHERE. Fix 2 computes hours in a derived
-- table and filters outside it. Both should return the same three subjects.
USE wst_school;

SELECT 'fix 1: repeat the expression' AS fix, code, units * 3 AS hours
FROM subjects
WHERE units * 3 > 6
UNION ALL
SELECT 'fix 2: derived table', code, hours
FROM (SELECT code, units * 3 AS hours FROM subjects) AS t
WHERE hours > 6;
