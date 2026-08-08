# Sales Performance Dashboard

A Sales Performance Dashboard built using SQL Server and Power BI to analyze sales, products, customers, and salesperson performance.

## Tools & Technologies

- SQL Server / SSMS
- SQL
- Power BI
- DAX
- Data Modeling

## Data

The project uses a relational Sales database containing:

- Orders
- Customers
- Products
- Employees

## SQL Analysis

SQL was used to:

- Combine related tables using `LEFT JOIN`
- Calculate total sales by product
- Calculate sales by salesperson
- Analyze monthly sales trends
- Count unique customers
- Sort and aggregate business data

## Power BI Dashboard

The dashboard includes:

- Total Sales
- Total Orders
- Average Sales
- Total Customers
- Sales by Product
- Sales by Salesperson
- Monthly Sales Trend
- Product filter
- Salesperson filter

## Key Insights

- Bottle generated the highest product sales.
- Mary generated the highest salesperson sales.
- February recorded the highest monthly sales.
- The dataset contains 5 unique customers.
- Total sales across the dataset were 380.

## Project Structure

```text
Sales-Performance-Dashboard/
│
├── Sales_Performance_Dashboard.pbix
├── sales_queries.sql
├── README.md
