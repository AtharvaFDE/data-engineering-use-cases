# 📊 Sales Data Aggregation & Analysis | MySQL + Python

## 📌 Project Overview

This project focuses on analyzing sales data using **MySQL and Python** to generate monthly, quarterly, and yearly sales reports.

It demonstrates SQL aggregation techniques, data filtering, query optimization using indexes, and data visualization with Python libraries.

The goal is to transform raw sales transactions into meaningful insights that help understand sales performance over different time periods.

## 🎯 Project Objectives

- Extract sales data from a MySQL database.
- Aggregate sales revenue by month, quarter, and year.
- Implement SQL `GROUP BY` and `HAVING` clauses.
- Optimize SQL queries using indexes on date columns.
- Connect MySQL with Python.
- Analyze and visualize sales trends using Pandas and Matplotlib.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database management and SQL queries |
| MySQL Workbench | Writing and executing SQL queries |
| Python | Data analysis |
| Jupyter Notebook | Interactive development |
| Pandas | Data manipulation and analysis |
| Matplotlib | Data visualization |
| MySQL Connector | Connecting Python with MySQL |

## 📂 Project Structure

```text
Sales-Data-Aggregation-Analysis/
│
├── Sales_Data_Aggregation_Analysis.ipynb
├── README.md
└── requirements.txt
```

## 📊 Key Features

### 1. Monthly Sales Aggregation
- Calculate total sales revenue for each month.
- Group transactions by year and month.
- Identify monthly sales trends.

### 2. Quarterly Sales Aggregation
- Calculate sales revenue for each quarter.
- Use MySQL `QUARTER()` function.
- Compare quarterly sales performance.

### 3. Yearly Sales Aggregation
- Calculate total annual sales revenue.
- Compare sales performance across different years.

### 4. SQL Filtering with HAVING
- Filter aggregated sales results.
- Identify months and quarters exceeding a specified revenue threshold.

### 5. Query Optimization
- Create indexes on date columns.
- Use `EXPLAIN` to analyze query execution plans.
- Write index-friendly date filtering conditions.

### 6. Data Visualization
- Monthly sales bar chart.
- Quarterly sales bar chart.
- Yearly sales trend line chart.

## 🗄️ Database Schema

**Database:** `sales_analysis`

**Table:** `sales`

| Column | Data Type | Description |
|---|---|---|
| sale_id | INT | Unique sales ID |
| product_name | VARCHAR(100) | Product name |
| quantity | INT | Quantity sold |
| price | DECIMAL(10,2) | Product price |
| sale_date | DATE | Date of transaction |

**Sales Revenue Calculation:**

```sql
SUM(quantity * price)
```

## 💻 SQL Concepts Implemented

- `SELECT`
- `SUM()`
- `YEAR()`
- `MONTH()`
- `QUARTER()`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `CREATE INDEX`
- `EXPLAIN`

## ⚙️ Installation & Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/Sales-Data-Aggregation-Analysis.git
```

### Step 2: Navigate to the Project

```bash
cd Sales-Data-Aggregation-Analysis
```

### Step 3: Install Required Libraries

```bash
pip install mysql-connector-python pandas matplotlib jupyter
```

Alternatively:

```bash
pip install -r requirements.txt
```

### Step 4: Configure MySQL

- Open MySQL Workbench.
- Create the `sales_analysis` database.
- Create the `sales` table.
- Insert your sales transaction records.
- Execute the monthly, quarterly, and yearly SQL queries.

### Step 5: Run Jupyter Notebook

```bash
jupyter notebook
```

Open:

`Sales_Data_Aggregation_Analysis.ipynb`

Update your MySQL connection credentials before executing the notebook.

## 📈 Expected Outputs

The project generates three main sales reports:

1. **Monthly Sales Report:** Revenue generated each month.
2. **Quarterly Sales Report:** Revenue generated in each quarter.
3. **Yearly Sales Report:** Total annual revenue.

Visualizations are generated using Matplotlib to make sales trends easier to understand.

## 🚀 Learning Outcomes

Through this project, I gained practical experience in:

- SQL-based data aggregation.
- Working with MySQL databases.
- Applying GROUP BY and HAVING clauses.
- Query optimization using database indexes.
- Connecting Python with MySQL.
- Data analysis using Pandas.
- Creating meaningful visualizations using Matplotlib.

## 👨‍💻 Author

**Atharva**

Software Developer | Python | MySQL | Data Analysis

---

⭐ If you find this project useful, consider giving it a star!
