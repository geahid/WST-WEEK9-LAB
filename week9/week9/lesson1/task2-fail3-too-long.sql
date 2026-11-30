-- Task 2, Failure 3: string longer than the VARCHAR(50) limit on first_name.
-- Run AFTER task2-build-and-break.sql. This is SUPPOSED to fail.
-- The SET line turns on strict mode for this run. Without it, some XAMPP
-- setups quietly cut the text short instead of raising an error.
-- Expect: #1406 - Data too long for column 'first_name' at row 1
USE wst_org;

SET SESSION sql_mode = 'STRICT_ALL_TABLES';

INSERT INTO members (student_no, first_name, last_name, email, program_id, year_level, joined_on)
VALUES ('2023-00003', 'Aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 'Dela Cruz', 'dave.dc@example.com', 1, 1, '2026-08-18');
