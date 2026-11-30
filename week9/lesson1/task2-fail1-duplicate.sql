-- Task 2, Failure 1: duplicate value in a UNIQUE column.
-- Run AFTER task2-build-and-break.sql. This is SUPPOSED to fail.
-- Expect: #1062 - Duplicate entry '2023-00001' for key 'uq_members_student_no'
USE wst_org;

INSERT INTO members (student_no, first_name, last_name, email, program_id, year_level, joined_on)
VALUES ('2023-00001', 'Ben', 'Cruz', 'ben.cruz@example.com', 1, 1, '2026-08-16');
