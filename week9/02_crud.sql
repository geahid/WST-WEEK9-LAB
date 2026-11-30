-- Task 2: CRUD in SQL
-- Run on a fresh schema (the ids below assume the tables are empty).

USE wst_lib;

-- CREATE: two members, three loans
INSERT INTO members (name) VALUES
  ('Maria Santos'),
  ('Juan Dela Cruz');

INSERT INTO loans (member_id, book_title, due_date) VALUES
  (1, 'Clean Code',                 '2026-12-10'),
  (1, 'The Pragmatic Programmer',   '2026-12-15'),
  (2, 'Database System Concepts',   '2026-12-12');

-- READ: all loans for one member (Maria, id = 1)
SELECT id, book_title, due_date
FROM loans
WHERE member_id = 1;

-- UPDATE: extend one loan's due date
UPDATE loans
SET due_date = '2026-12-20'
WHERE id = 1;

-- DELETE: remove one loan (returned book)
DELETE FROM loans
WHERE id = 2;

-- JOIN: member name + book title together
SELECT m.name, l.book_title, l.due_date
FROM members AS m
JOIN loans   AS l ON l.member_id = m.id
ORDER BY m.name, l.due_date;
