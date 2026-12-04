<div align="center">

# 🛒 Retail Sales Analysis Using SQL

**A relational SQL analysis project exploring retail sales, profitability, product performance, and customer segments.**

![SQL](https://img.shields.io/badge/SQL-336791?style=flat-square&logo=postgresql&logoColor=white)
![MySQL Syntax](https://img.shields.io/badge/SQL%20Dialect-MySQL--style-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Retail Analytics](https://img.shields.io/badge/Domain-Retail%20Analytics-2563EB?style=flat-square)

</div>

---

## 📌 Project Overview

This project analyzes a retail sales dataset using SQL. The repository includes a CSV dataset, a database/table creation script, a collection of analytical queries, and a project report.

The query set explores overall sales and profit, sales by region and category, product and customer performance, monthly and yearly trends, discount patterns, quantities, and ranking-style questions. The supplied query file includes MySQL-style syntax such as `LIMIT` and `MONTHNAME`, so it should be run in a compatible SQL environment or adapted before use in another database engine.

## 🎯 Project Objectives

- Create a database and table for the retail sales data.
- Load and validate the supplied CSV records.
- Calculate overall sales, profit, average sales, and quantity.
- Compare sales and profit across regions and categories.
- Identify high-performing products and customers.
- Analyze monthly and yearly sales patterns.
- Practice aggregation, grouping, filtering, sorting, and ranking queries.

## 🧰 Tools & Technologies

| Tool / Concept | Purpose |
|---|---|
| SQL | Data querying and business analysis |
| MySQL-compatible syntax | Query dialect used in parts of the supplied query file |
| CSV | Retail sales source data |
| Relational database | Structured storage for analysis |

## 📂 Repository Contents

| File | Description |
|---|---|
| `create_database.sql` | Database and table setup script |
| `retail_sales.csv` | Retail sales dataset |
| `sql_queries.sql` | Analytical SQL query collection |
| `Project_Report.docx` | Supplied project report |
| `ORIGINAL_README.md` | Original project notes retained for reference |

## 🔎 Analysis Areas

The supplied SQL queries cover questions such as:

- What is the total number of records/orders?
- What are the total and average sales?
- What is the total quantity sold?
- Which regions contribute the highest sales and profit?
- Which categories generate the most sales?
- Which products rank highest by sales or profit?
- How do sales vary by month and year?
- How do customer segments compare?
- Which products exceed a specified quantity threshold?
- What are the highest-sales and lowest-profit records?

These are examples of the analytical themes present in the query file; review the SQL script for the complete query set.

## 🚀 Getting Started

### Prerequisites

- A SQL database engine compatible with the supplied query syntax
- A SQL client such as MySQL Workbench or another database IDE
- Access to the repository CSV file

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/retail-sales-analysis-sql.git
cd retail-sales-analysis-sql
```

### 2. Create the database and table

Review `create_database.sql` and execute it in your SQL environment.

### 3. Load the CSV data

Import `retail_sales.csv` into the table created by the setup script. During import, verify:

- Column names and order
- Date parsing
- Numeric data types for sales, profit, discount, and quantity
- Text encoding and null handling

### 4. Run the analytical queries

Open `sql_queries.sql` and execute the queries after confirming that the target table name and columns match the imported dataset.

> **Dialect note:** The query file contains `LIMIT` and `MONTHNAME` syntax. These are not SQL Server T-SQL constructs. If you use SQL Server, convert the affected statements (for example, use `TOP` or `OFFSET/FETCH` for row limiting and an appropriate date-formatting expression for month names).

## 💡 Skills Demonstrated

- Relational database setup
- CSV data import and validation
- SQL aggregation with `SUM`, `AVG`, and `COUNT`
- `GROUP BY`, `HAVING`, and `ORDER BY`
- Regional, category, product, and segment analysis
- Date-based sales analysis
- Translating business questions into SQL queries

## ⚠️ Project Limitations

- The analysis is limited to the transactions and attributes present in the supplied retail CSV file.
- Results depend on the completeness, consistency, and correct import of dates, quantities, prices, discounts, and profit values.
- The SQL queries provide descriptive summaries; they do not forecast future sales or establish the causes of sales and profit changes.
- Customer, product, and regional conclusions are limited to the categories represented in the dataset.
- Query syntax may require adjustment for the SQL dialect being used.

## 📄 License

No license file was included with the supplied project files. Add a `LICENSE` file if you want to specify reuse and distribution permissions.
