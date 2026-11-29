CREATE DATABASE sales_analysis;

USE sales_analysis;

CREATE TABLE IF NOT EXISTS sales(
	sale_id INT AUTO_INCREMENT,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE,
    CONSTRAINT pk_sale_id PRIMARY KEY (sale_id)
);

INSERT INTO sales
(product_name, quantity, price, sale_date)
VALUES
('Laptop', 2, 50000, '2025-01-15'),
('Mobile', 3, 20000, '2025-01-20'),
('Laptop', 1, 50000, '2025-02-10'),
('Tablet', 4, 15000, '2025-02-15'),
('Mobile', 2, 20000, '2025-03-12'),
('Laptop', 3, 50000, '2025-04-05'),
('Tablet', 2, 15000, '2025-05-10'),
('Mobile', 5, 20000, '2025-07-15'),
('Laptop', 2, 50000, '2025-10-20'),
('Tablet', 3, 15000, '2026-01-10');

-- Analytics 

-- Generate monthly sales reports

SELECT
	YEAR(sale_date) as sales_year,
    MONTH(sale_date) as sales_month,
    SUM(quantity * price) as total_sales
FROM
	sales
GROUP BY 
	YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
	sales_year,
    sales_month;
    

-- Generate quarterly sales reports

SELECT
	YEAR(sale_date) as sales_year,
    QUARTER(sale_date) as sales_quarter,
    SUM(quantity * price) as total_sales
FROM
	sales
GROUP BY
	YEAR(sale_date),
    QUARTER(sale_date)
ORDER BY
	sales_year,
    sales_quarter;
    

-- Generate yearly sales reports

SELECT
	YEAR(sale_date) as sales_year,
    SUM(quantity * price) as yearly_sales
FROM
	sales
GROUP BY YEAR(sale_date)
ORDER BY sales_year;


-- Display only months where sales exceed ₹100,000

SELECT
	YEAR(sale_date) as sales_year,
    MONTH(sale_date) as sales_month,
    SUM(quantity * price) as total_sales
FROM
	sales
GROUP BY
	YEAR(sale_date),
    MONTH(sale_date) 
HAVING SUM(quantity * price) > 100000
ORDER BY sales_year,sales_month;

-- Optimize queries using indexes

CREATE INDEX idx_sale_date
ON sales(sale_date);





