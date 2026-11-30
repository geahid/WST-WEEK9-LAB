-- Week 9 Lesson 1, Task 3: Normalize a deliberately bad table
-- Paste the WHOLE file and click Go. It is safe to run again: it deletes
-- and rebuilds wst_store every time, so you never get "already exists".
-- phpMyAdmin only shows the result of the LAST query (the units count).
-- To see the STEP 5 check, run that query on its own afterwards.
-- Uses its own database so it doesn't mix with wst_org.

DROP DATABASE IF EXISTS wst_store;

CREATE DATABASE wst_store
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE wst_store;

-- =====================================================================
-- STEP 1: the bad table (exactly as given) + four rows
-- =====================================================================

CREATE TABLE bad_orders (
  order_id     INT,
  customer     VARCHAR(100),
  customer_tel VARCHAR(60),      -- sometimes two numbers, comma separated
  items        TEXT,             -- 'Coke x2, Bread x1, Load x1'
  supplier     VARCHAR(100),
  supplier_tel VARCHAR(40)
);

INSERT INTO bad_orders (order_id, customer, customer_tel, items, supplier, supplier_tel) VALUES
  (1, 'Maria Santos',   '0917-111-2222, 0928-333-4444', 'Coke x2, Bread x1, Load x1',   'Mang Tomas Trading',  '082-221-1000'),
  (2, 'Juan Dela Cruz', '0905-555-6666',                'Coke x1, Noodles x3',          'Mang Tomas Trading',  '082-221-1000'),
  (3, 'Maria Santos',   '0917-111-2222, 0928-333-4444', 'Bread x2, Load x2',            'Davao Bakery Supply', '082-300-5000'),
  (4, 'Ana Reyes',      '0939-777-8888',                'Coke x3, Noodles x2, Load x1', 'Mang Tomas Trading',  '082-221-1000');

/* =====================================================================
   STEP 2: DIAGNOSIS (what breaks which normal form)

   No primary key at all
     Nothing stops two rows from having the same order_id.

   1NF: every cell must hold one value, no repeating groups
     - items holds a LIST ('Coke x2, Bread x1, Load x1'). Items and their
       quantities are packed into one text cell.
     - customer_tel holds TWO numbers in one cell for Maria.

   2NF: no attribute may depend on only PART of a composite key
     As given, order_id alone could be the key, so 2NF can't break yet.
     It appears once 1NF is fixed: items get one row each, so the key
     becomes (order_id, item). The customer and supplier facts depend only
     on order_id, which is part of that key. That is a partial dependency.

   3NF: no non-key attribute may depend on another non-key attribute
     - customer_tel depends on customer, not on order_id.
     - supplier_tel depends on supplier, not on order_id.
     Maria's name and numbers are repeated on orders 1 and 3. Change one
     number and you must find every copy (update anomaly).

   Design note: in the given table the supplier belongs to the ORDER, so I
   kept it on orders. In a real shop it might belong to the item instead.
   ===================================================================== */

-- =====================================================================
-- STEP 3: the 3NF schema
-- =====================================================================

CREATE TABLE customers (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE customer_phones (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  customer_id INT UNSIGNED NOT NULL,
  phone       VARCHAR(20)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_customer_phone (customer_id, phone),
  CONSTRAINT fk_phones_customer
    FOREIGN KEY (customer_id) REFERENCES customers (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE suppliers (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  tel  VARCHAR(40)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_suppliers_name (name)
) ENGINE=InnoDB;

CREATE TABLE items (
  id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(60)  NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_items_name (name)
) ENGINE=InnoDB;

CREATE TABLE orders (
  id          INT UNSIGNED NOT NULL,          -- keeps the original order_id
  customer_id INT UNSIGNED NOT NULL,
  supplier_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT fk_orders_supplier
    FOREIGN KEY (supplier_id) REFERENCES suppliers (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
  order_id INT UNSIGNED      NOT NULL,
  item_id  INT UNSIGNED      NOT NULL,
  quantity SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (order_id, item_id),
  INDEX idx_order_items_item (item_id),
  CONSTRAINT fk_oi_order
    FOREIGN KEY (order_id) REFERENCES orders (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_oi_item
    FOREIGN KEY (item_id) REFERENCES items (id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- =====================================================================
-- STEP 4: move the same four orders into the new tables
-- Ids are written out by hand so you can see how each row maps over.
-- =====================================================================

INSERT INTO customers (id, name) VALUES
  (1, 'Maria Santos'),
  (2, 'Juan Dela Cruz'),
  (3, 'Ana Reyes');

INSERT INTO customer_phones (customer_id, phone) VALUES
  (1, '0917-111-2222'),
  (1, '0928-333-4444'),     -- Maria's second number, now its own row
  (2, '0905-555-6666'),
  (3, '0939-777-8888');

INSERT INTO suppliers (id, name, tel) VALUES
  (1, 'Mang Tomas Trading',  '082-221-1000'),
  (2, 'Davao Bakery Supply', '082-300-5000');

INSERT INTO items (id, name) VALUES
  (1, 'Coke'),
  (2, 'Bread'),
  (3, 'Load'),
  (4, 'Noodles');

INSERT INTO orders (id, customer_id, supplier_id) VALUES
  (1, 1, 1),
  (2, 2, 1),
  (3, 1, 2),
  (4, 3, 1);

INSERT INTO order_items (order_id, item_id, quantity) VALUES
  (1, 1, 2), (1, 2, 1), (1, 3, 1),     -- order 1: Coke x2, Bread x1, Load x1
  (2, 1, 1), (2, 4, 3),                -- order 2: Coke x1, Noodles x3
  (3, 2, 2), (3, 3, 2),                -- order 3: Bread x2, Load x2
  (4, 1, 3), (4, 4, 2), (4, 3, 1);     -- order 4: Coke x3, Noodles x2, Load x1

-- =====================================================================
-- STEP 5: check nothing was lost
-- Rebuilds every original line: 10 rows, one per item per order.
-- Compare them against the items text in bad_orders.
-- =====================================================================

SELECT o.id AS order_id,
       c.name AS customer,
       i.name AS item,
       oi.quantity,
       s.name AS supplier
FROM orders AS o
JOIN customers   AS c  ON c.id = o.customer_id
JOIN suppliers   AS s  ON s.id = o.supplier_id
JOIN order_items AS oi ON oi.order_id = o.id
JOIN items       AS i  ON i.id = oi.item_id
ORDER BY o.id, i.name;

-- =====================================================================
-- STEP 6: the question the bad table couldn't answer
-- "How many units of each item were sold?"
-- This uses GROUP BY, which is Lesson 2. Come back to it after that
-- lesson and make sure you can explain each line.
-- Expected: Bread 3, Coke 6, Load 4, Noodles 5.
-- =====================================================================

SELECT i.name AS item,
       SUM(oi.quantity) AS units_sold
FROM order_items AS oi
JOIN items AS i ON i.id = oi.item_id
GROUP BY i.id, i.name
ORDER BY i.name;
