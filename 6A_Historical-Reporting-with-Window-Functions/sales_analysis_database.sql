USE sales_analysis;

SELECT * FROM sales_table
LIMIT 10;

INSERT INTO sales_table (sale_date, amount)
VALUES

-- =====================
-- YEAR 2024
-- =====================
('2024-01-05', 5000),
('2024-01-15', 7000),
('2024-02-05', 6000),
('2024-02-15', 8000),
('2024-03-05', 7500),
('2024-03-15', 9500),
('2024-04-05', 8000),
('2024-04-15', 10000),
('2024-05-05', 9000),
('2024-05-15', 11000),
('2024-06-05', 10000),
('2024-06-15', 12000),
('2024-07-05', 11000),
('2024-07-15', 13000),
('2024-08-05', 12000),
('2024-08-15', 14000),
('2024-09-05', 13000),
('2024-09-15', 15000),
('2024-10-05', 14000),
('2024-10-15', 16000),
('2024-11-05', 15000),
('2024-11-15', 17000),
('2024-12-05', 16000),
('2024-12-15', 18000),

-- =====================
-- YEAR 2025
-- =====================
('2025-01-05', 8000),
('2025-01-15', 10000),
('2025-02-05', 9000),
('2025-02-15', 11000),
('2025-03-05', 10000),
('2025-03-15', 12000),
('2025-04-05', 11000),
('2025-04-15', 13000),
('2025-05-05', 12000),
('2025-05-15', 14000),
('2025-06-05', 13000),
('2025-06-15', 15000),
('2025-07-05', 14000),
('2025-07-15', 16000),
('2025-08-05', 15000),
('2025-08-15', 17000),
('2025-09-05', 16000),
('2025-09-15', 18000),
('2025-10-05', 17000),
('2025-10-15', 19000),
('2025-11-05', 18000),
('2025-11-15', 20000),
('2025-12-05', 19000),
('2025-12-15', 21000),

-- =====================
-- YEAR 2027
-- =====================
('2027-01-05', 15000),
('2027-01-15', 17000),
('2027-02-05', 16000),
('2027-02-15', 18000),
('2027-03-05', 17000),
('2027-03-15', 19000),
('2027-04-05', 18000),
('2027-04-15', 20000),
('2027-05-05', 19000),
('2027-05-15', 21000),
('2027-06-05', 20000),
('2027-06-15', 22000),
('2027-07-05', 21000),
('2027-07-15', 23000),
('2027-08-05', 22000),
('2027-08-15', 24000),
('2027-09-05', 23000),
('2027-09-15', 25000),
('2027-10-05', 24000),
('2027-10-15', 26000),
('2027-11-05', 25000),
('2027-11-15', 27000),
('2027-12-05', 26000),
('2027-12-15', 28000),

-- =====================
-- YEAR 2028
-- =====================
('2028-01-05', 18000),
('2028-01-15', 20000),
('2028-02-05', 19000),
('2028-02-15', 21000),
('2028-03-05', 20000),
('2028-03-15', 22000),
('2028-04-05', 21000),
('2028-04-15', 23000),
('2028-05-05', 22000),
('2028-05-15', 24000),
('2028-06-05', 23000),
('2028-06-15', 25000),
('2028-07-05', 24000),
('2028-07-15', 26000),
('2028-08-05', 25000),
('2028-08-15', 27000),
('2028-09-05', 26000),
('2028-09-15', 28000),
('2028-10-05', 27000),
('2028-10-15', 29000),
('2028-11-05', 28000),
('2028-11-15', 30000),
('2028-12-05', 29000),
('2028-12-15', 31000);

-- Check the date range
-- Check First order and Last order from sales table 

SELECT
	MIN(sale_date) as First_Order,
    MAX(sale_date) as Last_Order,
    COUNT(*) as Total_Orders
FROM
	sales_table;
    
-- Extract monthly sales data

SELECT
	MONTH(sale_date) as Monthly,
    SUM(amount) as total_sales
FROM
sales_table
GROUP BY MONTH(sale_date)
ORDER BY Monthly;


SELECT
	SUM(amount) as total_sales,
    ROW_NUMBER() OVER(
		PARTITION BY MONTH(sale_date)
        ORDER BY sale_date
    ) as monthly_data
FROM
	sales_table
GROUP By sale_date;


-- Calculate previous-period sales using LAG()
-- The LAG() function retrieves a value from a previous row without requiring a self-join.

WITH  monthly_sales AS (
	SELECT
		MONTH(sale_date) as Monthly,
        SUM(amount) as total_sales
	FROM
		sales_table
	GROUP BY MONTH(sale_date)
)
SELECT
	Monthly,
	total_sales,
    LAG(total_sales) OVER(
		ORDER BY Monthly
    ) as previous_month_sales
FROM
	monthly_sales;

-- Calculate Month-over-Month (MoM) growth

-- """
-- MOM Growth = current - previous
-- 			 ------------------ x 100
--                     100
-- """

WITH monthly_sales AS (
	SELECT
		MONTH(sale_date) AS Monthly,
        SUM(amount) as Total_Sales
	FROM
		sales_table
	GROUP BY 
		MONTH(sale_date)
),
sales_comparision AS (
	SELECT
	  Monthly,
      Total_Sales,
      LAG(Total_Sales,1) OVER(
		 ORDER BY Monthly
      ) as previous_monthly_value
	FROM monthly_sales
)
SELECT
	Monthly,
    Total_Sales,
    previous_monthly_value,
    ROUND(
		(Total_Sales - previous_monthly_value) / NULLIF(previous_monthly_value,0) * 100, 
    2)  as mom_growth_percentage
FROM
	sales_comparision;


-- Calculate Year-over-Year (YoY) growth

-- """
-- YOY Growth = current Year - previous Year
-- 			 ------------------ x 100
--                     100
-- """

WITH yearly_sales AS (
	SELECT 
		YEAR(sale_date) as Yearly,
        SUM(amount) as total_sales
	FROM
		sales_table
	GROUP BY Yearly
),
sales_comparision AS (
	SELECT
		Yearly,
        total_sales,
        LAG(total_sales,12) OVER(
			ORDER BY Yearly
        )  AS previous_yearly_sales
	FROM
		yearly_sales
)
SELECT
	Yearly,
    total_sales,
    previous_yearly_sales,
    ROUND(
		(total_sales - previous_yearly_sales) / previous_yearly_sales * 100
    ,2) as yoy_growth_percentage
FROM
	sales_comparision;
	

-- Combine MoM and YoY in one report

WITH  monthly_sales AS (
	SELECT
		YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS total_sales
	FROM
		sales_table
	GROUP BY 
		YEAR(sale_date), MONTH(sale_date)
),
sale_analysis AS (
	 SELECT
		Yearly,
        Monthly,
        total_sales,
        
        LAG(total_sales,12) OVER(
			ORDER BY Yearly , Monthly
        ) as previous_yearly_sales,
        
        LAG(total_sales,1) OVER(
			ORDER BY Yearly , Monthly
        ) as previous_monthly_sales
	FROM
		monthly_sales
)
SELECT
	Yearly,
    Monthly,
    previous_yearly_sales,
    previous_monthly_sales,
    total_sales,
    ROUND(
		( total_sales - previous_yearly_sales ) / previous_yearly_sales * 100
    ,2) AS yoy_growth_percentage,
	ROUND(
		( total_sales - previous_monthly_sales ) / previous_monthly_sales * 100
    ,2) AS mom_growth_percentage
FROM
	sale_analysis
ORDER BY 
	Yearly,
    Monthly;
	
    
    


