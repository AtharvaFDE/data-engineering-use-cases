CREATE DATABASE IF NOT EXISTS ecommerce;

USE ecommerce;

CREATE TABLE IF NOT EXISTS products (
	product_id INT AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    CONSTRAINT pk_product_id PRIMARY KEY(product_id)
);

CREATE TABLE IF NOT EXISTS customers (
	customer_id INT AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    CONSTRAINT pk_customer_id PRIMARY KEY(customer_id)
);

ALTER TABLE customers
ADD COLUMN city VARCHAR(50);

CREATE TABLE IF NOT EXISTS orders (
	order_id INT AUTO_INCREMENT,
    product_id INT,
    customer_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2),
    CONSTRAINT pk_order_id PRIMARY KEY (order_id)
);


-- Identify slow-running queries

SELECT *
FROM orders
WHERE customer_id = 500;

SELECT *
FROM orders
WHERE product_id = 100;

SELECT *
FROM orders
WHERE order_date BETWEEN '2026-01-01'
AND '2026-06-30';

-- Without suitable indexes, MySQL may perform a full table scan.

-- You can identify slow queries using MySQL's slow query log.

-- Enable it

SET GLOBAL slow_query_log = 'ON';

SET GLOBAL long_query_time = 1;

-- This records queries taking longer than one second. Check your MySQL configuration for the log file location:

SHOW VARIABLES LIKE 'slow_query_log_file';

-- Analyze execution plans using EXPLAIN
-- Before creating indexes, analyze your query.

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 500;


-- Create appropriate indexes
-- Now create indexes on frequently queried columns.

CREATE INDEX idx_orders_product_id
ON orders(product_id);

CREATE INDEX idx_orders_customer_id
ON orders(customer_id);

CREATE INDEX idx_orders_order_date
ON orders(order_date);

-- These indexes help MySQL locate matching records without scanning every row.

-- To Verify Indexes on a Specifc Table 

SHOW INDEX FROM orders;

-- Important: Indexes consume storage and add overhead to INSERT, UPDATE, and DELETE operations. Don't create indexes on every column automatically.

