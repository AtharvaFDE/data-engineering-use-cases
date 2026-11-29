
# 8A - Cross-Tabulation and Pivoting Data

## 📌 Project Overview

This project demonstrates Cross-Tabulation and Pivoting techniques using **MySQL and Python** to transform rows into columns and generate pivot-style reports.

It focuses on aggregating sales data based on product, product category, and monthly or quarterly time periods.

## 🎯 Objectives

- Transform rows into columns using SQL CASE statements.
- Perform cross-tabulation and data aggregation.
- Use GROUP_CONCAT() to combine multiple values.
- Generate monthly sales reports by product category.
- Aggregate sales by product and time period.
- Perform pivot operations using Python Pandas.
- Export pivot reports into Excel.

## 🛠️ Technologies Used

- MySQL
- Python
- Pandas
- SQLAlchemy
- PyMySQL
- Jupyter Notebook
- Excel

## 📂 Project Structure

```text
8A_Cross_Tabulation_and_Pivoting_Data/
│
├── cross_tabulation_pivoting.sql
├── cross_tabulation_pivoting.ipynb
├── pivot_sales.py
├── requirements.txt
├── monthly_sales_report.xlsx
└── README.md
```

## 📦 Installation

Install the required Python packages:

```bash
pip install -r requirements.txt
```

## 🗄️ MySQL Operations

This project covers:

1. Creating and managing sales tables.
2. Pivoting data using CASE WHEN.
3. Aggregating sales using SUM(), COUNT(), and AVG().
4. Combining values using GROUP_CONCAT().
5. Generating monthly and quarterly sales summaries.
6. Grouping sales by product and category.

## 🐍 Python Implementation

Python Pandas is used for data analysis and pivoting.

### Connect to MySQL

```python
import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "mysql+pymysql://root:password@localhost:3306/sample_data_db"
)
```

### Read Sales Data

```python
query = """
SELECT
    product_name,
    category,
    sale_date,
    quantity,
    amount
FROM sales_data_table
"""

df = pd.read_sql(query, engine)
```

### Generate Pivot Table

```python
df["sale_date"] = pd.to_datetime(df["sale_date"])
df["month"] = df["sale_date"].dt.month

pivot = pd.pivot_table(
    df,
    index="product_name",
    columns="month",
    values="amount",
    aggfunc="sum",
    fill_value=0,
    margins=True,
    margins_name="Total"
)

print(pivot)
```

## 📊 Key Concepts Covered

| Concept | Description |
|---|---|
| CASE WHEN | Conditional pivoting |
| GROUP_CONCAT() | Combining multiple values |
| GROUP BY | Grouping records |
| SUM() | Calculating total sales |
| pivot_table() | Python data pivoting |
| groupby() | Data aggregation |
| to_excel() | Exporting reports |

## 📈 Expected Outcomes

- Monthly sales reports by product category.
- Product-wise sales comparison.
- Quarterly sales summaries.
- Cross-tabulated sales reports.
- Excel reports generated using Python.

## 🚀 How to Run

1. Create the MySQL database.
2. Execute the SQL script.
3. Update your MySQL connection credentials in Python.
4. Install the required dependencies.
5. Open the Jupyter Notebook.
6. Run the notebook cells sequentially.
7. Generate and export the pivot reports.

## 👨‍💻 Author

**Atharva**

GitHub: [AtharvaFDE](https://github.com/AtharvaFDE)

---

⭐ If you find this project useful, consider giving it a star!
