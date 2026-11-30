-- Week 9 Lesson 2, setup: schema + seed data (Task 1, "Seed")
-- Paste the WHOLE file and click Go. It is safe to run again: it deletes and
-- rebuilds wst_school every time, which also resets the Task 3 index test.

DROP DATABASE IF EXISTS wst_school;

CREATE DATABASE wst_school
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_school;

CREATE TABLE students (
  id         INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  name       VARCHAR(100)     NOT NULL,
  email      VARCHAR(120)     NOT NULL,   -- no index on purpose: Task 3 (EXPLAIN) adds one
  year_level TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE subjects (
  id    INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  code  VARCHAR(10)      NOT NULL,
  title VARCHAR(100)     NOT NULL,
  units TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_subjects_code (code)
) ENGINE=InnoDB;

CREATE TABLE enrolments (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  student_id INT UNSIGNED NOT NULL,
  subject_id INT UNSIGNED NOT NULL,
  grade      DECIMAL(3,2) NULL,           -- NULL = not graded yet (1.00 best, 5.00 fail)
  PRIMARY KEY (id),
  UNIQUE KEY uq_enrolment (student_id, subject_id),   -- a student can't enrol twice in one subject
  INDEX idx_enrolments_subject (subject_id),
  CONSTRAINT fk_enrol_student
    FOREIGN KEY (student_id) REFERENCES students (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_enrol_subject
    FOREIGN KEY (subject_id) REFERENCES subjects (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 10 students. Isabel (9) and Jericho (10) are enrolled in nothing.
INSERT INTO students (id, name, email, year_level) VALUES
  (1,  'Ana Reyes',         'ana.reyes@example.com',         3),
  (2,  'Ben Cruz',          'ben.cruz@example.com',          2),
  (3,  'Carla Lim',         'carla.lim@example.com',         4),
  (4,  'Dave Dela Cruz',    'dave.delacruz@example.com',     3),
  (5,  'Elena Garcia',      'elena.garcia@example.com',      1),
  (6,  'Felix Ramos',       'felix.ramos@example.com',       3),
  (7,  'Grace Tan',         'grace.tan@example.com',         2),
  (8,  'Hector Villanueva', 'hector.villanueva@example.com', 4),
  (9,  'Isabel Mendoza',    'isabel.mendoza@example.com',    1),
  (10, 'Jericho Santos',    'jericho.santos@example.com',    2);

-- 4 subjects. GE101 doesn't start with IT3, and is the only 2-unit subject.
INSERT INTO subjects (id, code, title, units) VALUES
  (1, 'IT301', 'Web Systems and Technologies', 3),
  (2, 'IT302', 'Database Management Systems',  3),
  (3, 'IT305', 'Networking Fundamentals',      4),
  (4, 'GE101', 'Understanding the Self',       2);

-- 16 enrolments. NULL grade = ungraded (5 of them).
INSERT INTO enrolments (student_id, subject_id, grade) VALUES
  -- IT301: 6 enrolled, 4 graded
  (1, 1, 1.50), (2, 1, 2.00), (3, 1, 1.25), (4, 1, NULL), (6, 1, 2.50), (8, 1, NULL),
  -- IT302: 5 enrolled, 4 graded
  (1, 2, 1.75), (3, 2, NULL), (4, 2, 2.25), (7, 2, 3.00), (8, 2, 1.50),
  -- IT305: 3 enrolled, 2 graded
  (1, 3, 1.25), (6, 3, NULL), (7, 3, 2.00),
  -- GE101: 2 enrolled, 1 graded
  (2, 4, 1.75), (5, 4, NULL);
