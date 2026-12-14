# Day 3 – SQL for Data Analysis

## Project Overview
This project demonstrates SQL-based data analysis using a sample e-commerce database. The objective is to extract, manipulate and analyze structured data to generate meaningful business insights.

## Tools Used
- MySQL Server
- MySQL Workbench
- GitHub

## Dataset Description
A synthetic e-commerce dataset consisting of four related tables:

| Table | Records |
|---|---:|
| Customers | 10 |
| Products | 10 |
| Orders | 15 |
| Order_Details | 25 |
| **Total** | **60** |

## SQL Concepts Implemented
- Database and table creation
- Primary and foreign keys
- SELECT, WHERE and ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN and RIGHT JOIN
- Subqueries
- Sales revenue analysis
- Average Revenue Per User (ARPU)
- NULL value handling
- SQL Views
- Indexing and query optimization using EXPLAIN

## Key Business Insights
- 8 out of 10 registered customers placed orders.
- Rahul placed the highest number of orders.
- Electronics generated the highest category-wise revenue.
- T-Shirt was the best-selling product by quantity.
- Bookshelf recorded no sales.
- One customer had a missing email address.

## Project Files
- `Ecommerce_Database.sql` – Database creation and sample dataset insertion.
- `SQL_Analysis_Queries.sql` – 20 SQL queries and statements for data analysis.
- `Output_Screenshots/` – Screenshots of SQL queries and results.
- `README.md` – Project documentation.

## How to Run
1. Open MySQL Workbench.
2. Execute `Ecommerce_Database.sql` on a fresh database.
3. Execute `SQL_Analysis_Queries.sql` in sequence.
4. Review the query outputs and execution plans.

## Limitations
The dataset is synthetic and intended for educational purposes. Revenue calculations assume unchanged product prices. Index performance depends on the MySQL optimizer and dataset size.

## Conclusion
This project provided practical experience in relational databases, SQL querying, data analysis, business insights and query optimization.

## Author
**Akula Madhulatha**

Aspiring Data Analyst
