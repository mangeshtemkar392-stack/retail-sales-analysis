# Retail Sales Analysis

## Project overview
A MySQL project analyzing retail customers, products, orders, and order items.
It uses SQL queries to explore sales, revenue, customer activity, and order trends.

## Database
Database name: `retail_sales_analysis`

Tables:
- `customers`: customer names and cities
- `products`: product names, categories, and listed prices
- `orders`: customer, date, and status for each order
- `order_items`: products, quantities, and prices for each order

## Requirements
- MySQL Server
- MySQL Workbench or another MySQL client

## Setup
1. Run `schema.sql` to create the database and tables.
2. Run `seed.sql` to insert the sample data.
3. Run the queries in `analysis.sql`.

Run the scripts in this order: `schema.sql`, `seed.sql`, `analysis.sql`.

## SQL concepts practiced
- Filtering, sorting, and aggregate functions
- `GROUP BY` and `HAVING`
- Joins
- Subqueries and CTEs
- Window functions such as `ROW_NUMBER()` and running totals

## Sample findings
- Total orders: 12
- Customer with no orders: Ananya Das
- Highest-revenue city: Mumbai (136,000)
- Total revenue: 255,700
- Order statuses: 7 Completed, 3 Shipped, 1 Pending, 1 Cancelled

## Files
- `schema.sql` — creates the database and tables
- `seed.sql` — inserts sample data
- `analysis.sql` — answers the project questions
- `README.md` — project guide and findings