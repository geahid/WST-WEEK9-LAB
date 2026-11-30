-- Task 2, Failure 2: child row whose parent does not exist (program 999).
-- Run AFTER task2-build-and-break.sql. This is SUPPOSED to fail.
-- Expect: #1452 - Cannot add or update a child row: a foreign key constraint fails ...
USE wst_org;

INSERT INTO members (student_no, first_name, last_name, email, program_id, year_level, joined_on)
VALUES ('2023-00002', 'Carla', 'Lim', 'carla.lim@example.com', 999, 1, '2026-08-17');
