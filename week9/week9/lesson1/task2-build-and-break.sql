-- Week 9 Lesson 1, Task 2: Build it (tables + starting rows)
-- Paste the WHOLE file and click Go. It is safe to run again: it deletes
-- and rebuilds wst_org every time, so you never get "already exists".
--
-- The three deliberate failures are in their own files, because a failing
-- statement stops everything after it. Run them AFTER this file, one file at a time:
--   task2-fail1-duplicate.sql
--   task2-fail2-no-parent.sql
--   task2-fail3-too-long.sql

DROP DATABASE IF EXISTS wst_org;

CREATE DATABASE wst_org
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_org;

CREATE TABLE programs (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(10)  NOT NULL,
  name VARCHAR(100) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_programs_code (code)
) ENGINE=InnoDB;

CREATE TABLE members (
  id         INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  student_no VARCHAR(15)      NOT NULL,
  first_name VARCHAR(50)      NOT NULL,
  last_name  VARCHAR(50)      NOT NULL,
  email      VARCHAR(120)     NOT NULL,
  program_id INT UNSIGNED     NOT NULL,
  year_level TINYINT UNSIGNED NOT NULL,
  joined_on  DATE             NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_members_student_no (student_no),
  UNIQUE KEY uq_members_email (email),
  CONSTRAINT fk_members_program
    FOREIGN KEY (program_id) REFERENCES programs (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE events (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title      VARCHAR(120) NOT NULL,
  venue      VARCHAR(100) NOT NULL,
  event_date DATE         NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE attendance (
  member_id     INT UNSIGNED NOT NULL,
  event_id      INT UNSIGNED NOT NULL,
  checked_in_at DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (member_id, event_id),
  INDEX idx_attendance_event (event_id),
  CONSTRAINT fk_attendance_member
    FOREIGN KEY (member_id) REFERENCES members (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_attendance_event
    FOREIGN KEY (event_id) REFERENCES events (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Starting rows, so the failure files have something to collide with
INSERT INTO programs (code, name) VALUES
  ('BSIT', 'BS Information Technology'),
  ('BSCS', 'BS Computer Science');

INSERT INTO members (student_no, first_name, last_name, email, program_id, year_level, joined_on)
VALUES ('2023-00001', 'Ana', 'Reyes', 'ana.reyes@example.com', 1, 2, '2026-08-15');


/* =====================================================================
   RECORDED ERRORS (paste YOUR exact messages; write the last line in your own words)

   Failure 1: duplicate in a UNIQUE column
   Message : <paste the exact message here>
   Protecting me from: <your own words: two members sharing one student number>

   Failure 2: child row with no parent
   Message : <paste the exact message here>
   Protecting me from: <your own words: a member pointing at a program that does not exist>

   Failure 3: string longer than VARCHAR limit
   Message : <paste the exact message here>
   Protecting me from: <your own words: data silently cut off or overflowing the column>
   ===================================================================== */
