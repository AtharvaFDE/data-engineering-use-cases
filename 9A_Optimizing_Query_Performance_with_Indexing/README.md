# 9. Optimizing Query Performance with Indexing (MySQL)

## 📌 Project Overview

This project focuses on optimizing MySQL database query performance using indexing techniques. It demonstrates how indexes improve query execution speed, reduce table scans, and make database operations more efficient.

The project uses a large e-commerce dataset to analyze query performance before and after indexing.

## 🎯 Objectives

- Identify slow-running SQL queries.
- Analyze query execution plans using `EXPLAIN`.
- Create indexes on frequently queried columns.
- Optimize queries using single-column and composite indexes.
- Measure query performance before and after indexing.
- Understand the impact of indexing on database performance.

## 🛠️ Technologies Used

- **Database:** MySQL 8.0+
- **Tools:** MySQL Workbench
- **Language:** SQL

## 📊 Dataset Information

The project uses three CSV files containing 10 lakh (1,000,000) records each.

| Dataset | Records |
|---|---:|
| products.csv | 1,000,000 |
| customers.csv | 1,000,000 |
| orders.csv | 1,000,000 |
| **Total** | **3,000,000** |

### Table Structure

**1. Products**

- product_id
- product_name
- category
- price

**2. Customers**

- customer_id
- customer_name
- email
- city

**3. Orders**

- order_id
- product_id
- customer_id
- order_date
- quantity
- total_amount

## 🗄️ Database Setup

Create the database:

```sql
CREATE DATABASE ecommerce;

USE ecommerce;
```

### Create Tables

```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2)
);
```

## 🔍 Step 1: Identify Slow Queries

Example queries:

```sql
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
```

## 🔍 Step 2: Analyze Queries Using EXPLAIN

Check the execution plan before creating indexes:

```sql
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 500;
```

Important execution plan fields:

- `type`: Access method.
- `possible_keys`: Potential indexes.
- `key`: Index selected by MySQL.
- `rows`: Estimated rows examined.
- `Extra`: Additional execution information.

## ⚡ Step 3: Create Indexes

Create indexes on frequently queried columns:

```sql
CREATE INDEX idx_orders_product_id
ON orders(product_id);

CREATE INDEX idx_orders_customer_id
ON orders(customer_id);

CREATE INDEX idx_orders_order_date
ON orders(order_date);
```

### Create Composite Index

For queries filtering by customer and order date:

```sql
CREATE INDEX idx_customer_date
ON orders(customer_id, order_date);
```

## 📈 Step 4: Analyze Performance After Indexing

Run the same queries again:

```sql
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 500;
```

Compare the execution plan before and after indexing.

Check the indexes:

```sql
SHOW INDEX FROM orders;
```

## 🚀 Step 5: Query Performance Testing

Compare query execution performance:

```sql
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE product_id = 100;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 500;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_date BETWEEN '2026-01-01'
AND '2026-06-30';
```

Record the execution time and rows examined for each query before and after indexing.

## 📋 Expected Results

| Metric | Before Indexing | After Indexing |
|---|---|---|
| Query execution time | Higher | Potentially lower |
| Table scanning | May require full scan | Can use index lookup |
| Rows examined | Potentially higher | Potentially lower |
| Query efficiency | Lower | Improved |

*Actual improvements depend on table size, data distribution, query selectivity, and MySQL's query optimizer.*

## 💡 Key Learnings

- Understanding MySQL indexing.
- Identifying slow SQL queries.
- Analyzing execution plans using EXPLAIN.
- Implementing single-column indexes.
- Implementing composite indexes.
- Measuring query execution performance.
- Understanding index selection and optimization.

## 🏁 Conclusion

This project demonstrates how MySQL indexing can improve database query performance. By analyzing execution plans, creating appropriate indexes, and comparing query execution times, we can optimize database operations and improve overall query efficiency.

**Project Focus:** MySQL Query Performance Optimization Using Indexing.

---

⭐ If you find this project useful, consider giving the repository a star!
