-- Week 9 Lesson 2: queries.sql
-- Run these on the wst_school database (click it first, then the SQL tab).
-- Run the queries one at a time so you can see each result.

USE wst_school;

-- =====================================================================
-- TASK 1: Seed and read (data is in setup.sql)
-- =====================================================================

-- Q1. All students, sorted by name (A to Z). Expect 10 rows, Ana first, Jericho last.
SELECT id, name, email, year_level
FROM students
ORDER BY name;

-- Q2. Students in year 3 or 4. Expect 5 rows: Ana, Carla, Dave, Felix, Hector.
SELECT id, name, year_level
FROM students
WHERE year_level IN (3, 4)
ORDER BY name;

-- Q3. Subjects whose code starts with IT3. Expect 3 rows: IT301, IT302, IT305 (GE101 is left out).
SELECT id, code, title, units
FROM subjects
WHERE code LIKE 'IT3%';

-- Q4. Ungraded enrolments (grade was never entered). Expect 5 rows.
SELECT id, student_id, subject_id, grade
FROM enrolments
WHERE grade IS NULL;

-- Q5. The first 5 students alphabetically after skipping the first 3.
-- Skips Ana, Ben, Carla, so expect Dave, Elena, Felix, Grace, Hector.
SELECT id, name
FROM students
ORDER BY name
LIMIT 5 OFFSET 3;

-- =====================================================================
-- TASK 2: Join and summarise
-- =====================================================================

-- Q6. Every enrolment as student name + subject code + grade, sorted by name.
-- Expect 16 rows. Ungraded enrolments show NULL in the grade column.
SELECT st.name AS student,
       sub.code AS subject_code,
       e.grade
FROM enrolments AS e
JOIN students AS st  ON st.id  = e.student_id
JOIN subjects AS sub ON sub.id = e.subject_id
ORDER BY st.name, sub.code;

-- Q7. Students enrolled in nothing (LEFT JOIN ... IS NULL).
-- LEFT JOIN keeps every student; students with no enrolment get NULLs on the
-- enrolments side, and the WHERE keeps only those. Expect Isabel Mendoza and Jericho Santos.
SELECT st.id, st.name
FROM students AS st
LEFT JOIN enrolments AS e ON e.student_id = st.id
WHERE e.id IS NULL
ORDER BY st.name;

-- Q8. Per subject: how many enrolled, how many graded, and the average grade.
-- COUNT(*) counts every enrolment row. COUNT(grade) skips NULLs, so ungraded rows
-- are not counted, and AVG(grade) ignores them too.
-- Expect IT301 6/4/1.81, IT302 5/4/2.13, IT305 3/2/1.63, GE101 2/1/1.75.
SELECT sub.code,
       COUNT(*)              AS enrolled,
       COUNT(e.grade)        AS graded,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM subjects AS sub
JOIN enrolments AS e ON e.subject_id = sub.id
GROUP BY sub.id, sub.code
ORDER BY sub.code;

-- Q9. Only the subjects with more than 3 enrolled, most popular first.
-- HAVING filters after the counting (WHERE can't, because the count doesn't exist yet).
-- Expect IT301 (6) then IT302 (5). IT305 has exactly 3, so it is left out.
SELECT sub.code,
       COUNT(*) AS enrolled
FROM subjects AS sub
JOIN enrolments AS e ON e.subject_id = sub.id
GROUP BY sub.id, sub.code
HAVING COUNT(*) > 3
ORDER BY enrolled DESC;
