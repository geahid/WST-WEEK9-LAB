-- Task 1: Design & create
-- Run in phpMyAdmin > SQL tab (or import this file).

CREATE DATABASE IF NOT EXISTS wst_lib
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_lib;

CREATE TABLE members (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE loans (
  id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  member_id  INT UNSIGNED NOT NULL,
  book_title VARCHAR(200) NOT NULL,
  due_date   DATE NOT NULL,
  PRIMARY KEY (id),
  INDEX idx_loans_member (member_id),
  CONSTRAINT fk_loans_member
    FOREIGN KEY (member_id) REFERENCES members (id)
    ON DELETE RESTRICT   -- can't delete a member who still has loans
    ON UPDATE CASCADE
) ENGINE=InnoDB;
