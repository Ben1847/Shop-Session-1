-- =====================================================================
-- schema.sql – the TABLES of the online shop (DDL)
-- ---------------------------------------------------------------------
-- 14 Dec, Session 1. db.js will run this file every time the server starts.
-- IF NOT EXISTS = each table is only created the first time.
--
-- The ERD:   customers 1 ──< orders 1 ──< order_items >── 1 products
-- =====================================================================

-- The table you already have (it was inside db.js):
CREATE TABLE IF NOT EXISTS products (
  id       INTEGER PRIMARY KEY AUTOINCREMENT,
  name     TEXT    NOT NULL,
  price    REAL    NOT NULL,
  category TEXT    NOT NULL,
  stock    INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS customers (
  id    INTEGER PRIMARY KEY AUTOINCREMENT,
  name  TEXT    NOT NULL,
  email TEXT    NOT NULL  UNIQUE
);

CREATE  TABLE IF  NOT EXISTS  orders (
  id           INTEGER  PRIMARY KEY AUTOINCREMENT,
  customer_id  INTEGER  NOT NULL,
  order_date   TEXT     NOT NULL  DEFAULT (date('now')),
  FOREIGN KEY (customer_id) REFERENCES  customers(id)
);

CREATE TABLE  IF  NOT EXISTS  order_items (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id   INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  quantity   INTEGER NOT NULL CHECK (quantity > 0),
  price      REAL    NOT NULL,
  FOREIGN KEY (order_id)   REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);