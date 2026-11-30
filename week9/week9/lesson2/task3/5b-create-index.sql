-- Task 3, Test 5b: add the index. Run this once, between 5a and 5c.
USE wst_school;

CREATE INDEX idx_students_email ON students (email);
