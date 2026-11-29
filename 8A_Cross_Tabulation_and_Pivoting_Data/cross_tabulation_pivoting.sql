CREATE DATABASE IF NOT EXISTS Sample_data_db;

CREATE TABLE IF NOT EXISTS sales_data_table (
	sale_id INT AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sale_date DATE,
    quantity INT,
    amount DECIMAL(10,2),
    CONSTRAINT pk_sale_id PRIMARY KEY(sale_id)
);

INSERT INTO sales_data_table
(product_name, category, sale_date, quantity, amount)
VALUES
('Laptop', 'Electronics', '2026-01-15', 2, 100000),
('Mobile', 'Electronics', '2026-01-20', 3, 60000),
('Chair', 'Furniture', '2026-01-25', 5, 25000),
('Laptop', 'Electronics', '2026-02-10', 1, 50000),
('Mobile', 'Electronics', '2026-02-15', 2, 40000),
('Table', 'Furniture', '2026-02-20', 3, 45000),
('Chair', 'Furniture', '2026-03-05', 4, 20000),
('Laptop', 'Electronics', '2026-03-12', 2, 100000),
('Mobile', 'Electronics', '2026-03-18', 1, 20000);

SELECT * FROM sales_data_table;

-- Pivot data using CASE statements

-- Convert monthly sales rows into separate month columns.

SELECT
    category,

    SUM(CASE
        WHEN MONTH(sale_date) = 1
        THEN amount ELSE 0
    END) AS January,

    SUM(CASE
        WHEN MONTH(sale_date) = 2
        THEN amount ELSE 0
    END) AS February,

    SUM(CASE
        WHEN MONTH(sale_date) = 3
        THEN amount ELSE 0
    END) AS March,

    SUM(amount) AS Total_Sales

FROM sales_data_table
GROUP BY category;
    
-- Pivot sales by product
-- Display each product's monthly sales.


SELECT
    product_name,

    SUM(CASE
        WHEN MONTH(sale_date) = 1
        THEN amount ELSE 0
    END) AS January,

    SUM(CASE
        WHEN MONTH(sale_date) = 2
        THEN amount ELSE 0
    END) AS February,

    SUM(CASE
        WHEN MONTH(sale_date) = 3
        THEN amount ELSE 0
    END) AS March,

    SUM(amount) AS Total_Sales

FROM sales_data_table
GROUP BY product_name;


-- Aggregate sales by time period and product
-- You can use YEAR() and MONTH() to group sales by month and product.

SELECT
	product_name,
    YEAR(sale_date) AS sales_year,
    MONTH(sale_date) AS sales_month,
    DAY(sale_date) AS sales_day,
    SUM(quantity) AS total_quantity,
    SUM(amount) AS total_sales
FROM
	sales_data_table
GROUP BY 
	product_name,
    YEAR(sale_date),
    MONTH(sale_date),
    DAY(sale_date)
ORDER BY 
	sales_year,
    sales_month,
    sales_day,
    product_name;

-- You can also aggregate quarterly sales:

SELECT
	category,
    QUARTER(sale_date) AS quarter,
    SUM(amount) AS total_sales
FROM
	sales_data_table
GROUp BY
	category,
    QUARTER(sale_date);
    
-- GROUP_CONCAT() combines multiple row values into a single string.

SELECT
	category,
    GROUP_CONCAT(
		DISTINCT product_name
        ORDER BY product_name
        SEPARATOR ','
    ) AS products
FROM 
	sales_data_table
GROUP BY
	category;
    

-- Combine monthly product sales information.

SELECT
	MONTH(sale_date) as sales_month,
    GROUP_CONCAT(
		CONCAT(
			product_name,
            ':',
            amount
        )
        ORDER BY product_name
        SEPARATOR '|'
    ) AS sales_details
FROM
	sales_data_table
GROUP BY 
	MONTH(sale_date);