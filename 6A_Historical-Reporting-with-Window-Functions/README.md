# 📊 Historical Reporting with Window Functions

## 📌 Project Overview

This project focuses on analyzing historical sales data using **MySQL Window Functions and Python**. The objective is to compare sales performance across different time periods, identify trends, calculate growth rates, and generate meaningful business insights.

MySQL is used for data extraction and historical reporting, while Python and Jupyter Notebook are used for Exploratory Data Analysis (EDA) and data visualization.

## 🎯 Project Objectives

- Analyze historical sales performance.
- Calculate previous-period sales using `LAG()`.
- Calculate Month-over-Month (MoM) Growth.
- Calculate Year-over-Year (YoY) Growth.
- Identify highest and lowest-performing months.
- Analyze monthly and yearly sales trends.
- Calculate moving averages.
- Calculate cumulative sales.
- Rank months based on sales performance.
- Visualize historical sales performance using Python.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database and SQL analysis |
| MySQL Workbench | SQL query execution |
| Python | Data analysis |
| Jupyter Notebook | Interactive analysis |
| Pandas | Data manipulation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQLAlchemy | Database connectivity |
| PyMySQL | MySQL-Python connection |

## 📂 Dataset Description

The project uses a sales dataset containing the following columns:

| Column Name | Description |
|---|---|
| `sale_id` | Unique sales transaction ID |
| `sale_date` | Date of sales transaction |
| `amount` | Sales amount |

The dataset contains historical sales records across multiple years.

---

# 🗄️ SQL Queries and Analysis

## 1. Retrieve Sales Data

Extract sales records from the sales table.

```sql
SELECT *
FROM sales_table
ORDER BY sale_date;
```

## 2. Monthly Sales Aggregation

Calculate total sales for each month using `SUM()`, `YEAR()`, and `MONTH()`.

```sql
SELECT
    YEAR(sale_date) AS Yearly,
    MONTH(sale_date) AS Monthly,
    SUM(amount) AS Total_Sales
FROM sales_table
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    Yearly,
    Monthly;
```

## 3. Previous Month Sales Using LAG()

Use the `LAG()` window function to retrieve sales from the previous month.

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,

    LAG(Total_Sales, 1) OVER (
        ORDER BY Yearly, Monthly
    ) AS Previous_Month_Sales

FROM monthly_sales;
```

## 4. Month-over-Month (MoM) Growth

Calculate the percentage change in sales compared to the previous month.

**Formula:**

MoM Growth = ((Current Month Sales - Previous Month Sales) / Previous Month Sales) × 100

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),

sales_comparison AS (
    SELECT
        Yearly,
        Monthly,
        Total_Sales,

        LAG(Total_Sales, 1) OVER (
            ORDER BY Yearly, Monthly
        ) AS Previous_Month_Sales

    FROM monthly_sales
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,
    Previous_Month_Sales,

    ROUND(
        (Total_Sales - Previous_Month_Sales)
        / NULLIF(Previous_Month_Sales, 0) * 100,
        2
    ) AS MoM_Growth_Percentage

FROM sales_comparison
ORDER BY Yearly, Monthly;
```

## 5. Year-over-Year (YoY) Growth

Compare monthly sales with the same month in the previous year.

**Formula:**

YoY Growth = ((Current Year Sales - Previous Year Sales) / Previous Year Sales) × 100

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),

sales_comparison AS (
    SELECT
        Yearly,
        Monthly,
        Total_Sales,

        LAG(Total_Sales, 12) OVER (
            ORDER BY Yearly, Monthly
        ) AS Previous_Year_Sales

    FROM monthly_sales
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,
    Previous_Year_Sales,

    ROUND(
        (Total_Sales - Previous_Year_Sales)
        / NULLIF(Previous_Year_Sales, 0) * 100,
        2
    ) AS YoY_Growth_Percentage

FROM sales_comparison
ORDER BY Yearly, Monthly;
```

**Note:** `LAG(Total_Sales, 12)` assumes that every calendar month is present in the monthly dataset. Missing months should be filled using a calendar table before performing YoY comparisons.

## 6. Combined MoM and YoY Analysis

Combine both growth calculations into one historical sales report.

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),

sales_analysis AS (
    SELECT
        Yearly,
        Monthly,
        Total_Sales,

        LAG(Total_Sales, 1) OVER (
            ORDER BY Yearly, Monthly
        ) AS Previous_Month_Sales,

        LAG(Total_Sales, 12) OVER (
            ORDER BY Yearly, Monthly
        ) AS Previous_Year_Sales

    FROM monthly_sales
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,
    Previous_Month_Sales,
    Previous_Year_Sales,

    ROUND(
        (Total_Sales - Previous_Month_Sales)
        / NULLIF(Previous_Month_Sales, 0) * 100,
        2
    ) AS MoM_Growth,

    ROUND(
        (Total_Sales - Previous_Year_Sales)
        / NULLIF(Previous_Year_Sales, 0) * 100,
        2
    ) AS YoY_Growth

FROM sales_analysis
ORDER BY Yearly, Monthly;
```

## 7. Three-Month Moving Average

Calculate the average sales of the current month and previous two months.

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,

    ROUND(
        AVG(Total_Sales) OVER (
            ORDER BY Yearly, Monthly
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS Moving_Average_3_Months

FROM monthly_sales;
```

## 8. Cumulative Sales Analysis

Calculate running cumulative sales over time.

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,

    SUM(Total_Sales) OVER (
        ORDER BY Yearly, Monthly
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Cumulative_Sales

FROM monthly_sales;
```

## 9. Rank Top-Performing Months

Use `RANK()` to rank months based on total sales.

```sql
WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS Yearly,
        MONTH(sale_date) AS Monthly,
        SUM(amount) AS Total_Sales
    FROM sales_table
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
)

SELECT
    Yearly,
    Monthly,
    Total_Sales,

    RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank

FROM monthly_sales;
```

---

# 🐍 Python Analysis

Connected MySQL with Python using SQLAlchemy and PyMySQL, then imported the sales analysis into Pandas DataFrames.

Performed the following analyses:

1. Overall Sales Performance.
2. Monthly Sales Trend Analysis.
3. MoM Growth Analysis.
4. YoY Growth Analysis.
5. Yearly Sales Comparison.
6. Three-Month Moving Average.
7. Top 5 Highest Performing Months.
8. Bottom 5 Lowest Performing Months.
9. Monthly Seasonality Analysis.
10. Yearly vs Monthly Sales Heatmap.
11. Automated Business Insights.

## 📈 Data Visualizations

The project includes:

- Historical Monthly Sales Trend.
- Month-over-Month Growth Chart.
- Year-over-Year Growth Chart.
- Yearly Sales Comparison.
- Moving Average Trend.
- Top 5 Performing Months.
- Bottom 5 Performing Months.
- Monthly Sales Seasonality.
- Yearly vs Monthly Sales Heatmap.

## 📦 Installation & Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/AtharvaFDE/6A_Historical-Reporting-with-Window-Functions.git
```

### Step 2: Install Required Libraries

```bash
pip install pandas numpy matplotlib seaborn sqlalchemy pymysql jupyter
```

### Step 3: Configure MySQL Connection

```python
from sqlalchemy import create_engine

engine = create_engine(
    "mysql+pymysql://root:YOUR_PASSWORD@localhost:3306/YOUR_DATABASE"
)
```

Replace the database credentials with your own MySQL configuration.

### Step 4: Run Jupyter Notebook

```bash
jupyter notebook
```

Open the project notebook and execute the cells sequentially.

## 💡 Business Questions Answered

- Which month generated the highest sales?
- Which month experienced the lowest sales?
- Are sales increasing or decreasing over time?
- Which months have the highest MoM growth?
- How does current-year performance compare with the previous year?
- Are there recurring seasonal sales patterns?
- What is the overall historical sales trend?

## 📚 SQL Concepts Practiced

- Common Table Expressions (CTEs).
- Window Functions.
- `LAG()` and `LEAD()`.
- `GROUP BY`.
- `SUM()` and `AVG()`.
- `RANK()` and `DENSE_RANK()`.
- Moving Averages.
- Cumulative Sales.
- Date and Time Functions.
- Growth Rate Calculations.

## 🚀 Learning Outcomes

Through this project, I gained practical experience in:

- Writing advanced SQL queries using window functions.
- Performing historical sales comparisons.
- Calculating MoM and YoY growth rates.
- Connecting MySQL databases with Python.
- Performing Exploratory Data Analysis (EDA).
- Creating meaningful business visualizations.
- Generating insights from historical sales data.

## 👨‍💻 Author

**Atharva**

GitHub: [@AtharvaFDE](https://github.com/AtharvaFDE)

---

⭐ If you find this project useful, feel free to explore and contribute!
