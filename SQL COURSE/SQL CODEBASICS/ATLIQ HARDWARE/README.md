# AtliQ Hardware - SQL Sales Analytics Project

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Analytics](https://img.shields.io/badge/Focus-Business_Analytics-FF6F00?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Complete-28A745?style=for-the-badge)

An end-to-end SQL analytics project that analyzes hardware sales data for **AtliQ Hardware**, a fictional global consumer electronics company. The project answers finance and sales questions using customer, product, calendar, gross-price, discount, and sales datasets.

This repository demonstrates the ability to translate business requirements into analytical SQL, optimize repeated calculations, build reusable reporting views, and identify top-performing markets, customers, products, and regions.

---

## Table of Contents

- [Business Problem](#business-problem)
- [Project Objectives](#project-objectives)
- [Key Results and Insights](#key-results-and-insights)
- [SQL Concepts Used](#sql-concepts-used)
- [AtliQ Fiscal Calendar](#atliq-fiscal-calendar)
- [Project Structure](#project-structure)
- [Database Tables](#database-tables)
- [Query Outputs](#query-outputs)
- [How to Use This Project](#how-to-use-this-project)
- [Example Business Analysis](#example-business-analysis)
- [Resume Description](#resume-description)
- [Skills Demonstrated](#skills-demonstrated)

---

## Business Problem

AtliQ Hardware serves customers across multiple countries and regions. Management needs SQL-driven reports to understand:

- Monthly and yearly gross sales performance
- Customer-specific sales contribution
- Net sales after pre-invoice and post-invoice deductions
- Top markets, customers, and products
- Regional sales contribution and market share
- Top-performing products within each division
- Market performance based on quantity sold

The project converts raw transactional data into decision-ready reports for FY 2020 and FY 2021.

---

## Project Objectives

- Create reusable fiscal-year and quarter calculations
- Analyze Croma and Amazon sales in the Indian market
- Calculate gross sales at product and monthly levels
- Build a complete gross-to-net sales reporting pipeline
- Rank top markets, customers, products, divisions, and regions
- Calculate percentage contribution and regional market share
- Demonstrate SQL query optimization using date tables and views
- Apply stored-procedure and ranking concepts to business questions

---

## Key Results and Insights

The SQL queries generate reports such as:

- Croma's product-wise sales report for FY 2021
- Croma's monthly and yearly gross sales
- Amazon India's monthly gross sales
- Top 5 markets, customers, and products by net sales
- Top 10 customer net-sales share
- Regional net-sales share for each customer
- Top 2 markets in each region by gross sales
- Top 3 products in each division by quantity sold
- Gold/Silver market classification based on quantity sold

The exported [Market Share.csv](./Market%20Share.csv) contains a FY 2021 customer-level net-sales share example. Amazon has the largest listed share at approximately **13.23%**, followed by Atliq Exclusive and Atliq e Store.

---

## SQL Concepts Used

This project applies the following SQL concepts:

- `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, and `ORDER BY`
- Inner joins across fact and dimension tables
- User-defined functions
- Common Table Expressions (CTEs)
- Window functions
- `DENSE_RANK()`
- `PARTITION BY`
- Aggregate functions
- `CASE`-based classification
- Calculated columns
- Views
- Stored-procedure logic
- Fiscal-year and quarter transformations
- Performance optimization

---

## AtliQ Fiscal Calendar

AtliQ Hardware starts its fiscal year in September.

| Fiscal Quarter | Calendar Months |
|---|---|
| Q1 | September, October, November |
| Q2 | December, January, February |
| Q3 | March, April, May |
| Q4 | June, July, August |

For example:

- FY 2021 includes September 2020 through August 2021
- September to November belongs to Q1
- December to February belongs to Q2
- March to May belongs to Q3
- June to August belongs to Q4

The [date_seed.csv](./date_seed.csv) file represents calendar-date seed data used while working with fiscal-year mapping.

---

## Project Structure

| File | Description |
|---|---|
| [`01_(Croma India product wise sales report for FY 2021 ).sql`](./01_(Croma%20India%20product%20wise%20sales%20report%20for%20FY%202021%20).sql) | Croma product-wise sales report for FY 2021 |
| [`02_(CROMA monthly totalgross sales).sql`](./02_(CROMA%20monthly%20totalgross%20sales).sql) | Monthly gross sales for Croma and Amazon India |
| [`03_(Croma yearly sales total).sql`](./03_(Croma%20yearly%20sales%20total).sql) | Yearly gross sales for Croma India |
| [`04_(Stored_procedure and else more).sql`](./04_(Stored_procedure%20and%20else%20more).sql) | Market quantity aggregation and market-badge exercise |
| [`05_(reports for top and more).sql`](./05_(reports%20for%20top%20and%20more).sql) | Gross sales joined with product and discount data |
| [`06_(reports performance 1).sql`](./06_(reports%20performance%201).sql) | Optimized reporting using `dim_date` |
| [`07_(reports performance 2).sql`](./07_(reports%20performance%202).sql) | Gross-to-net sales view pipeline |
| [`08_TOP ( market ,cusomters,prodcuts)  by net sales.sql`](./08_TOP%20(%20market%20,cusomters,prodcuts)%20%20by%20net%20sales.sql) | Top markets, customers, and products by net sales |
| [`09_market_share_%_bynetSales.sql`](./09_market_share_%25_bynetSales.sql) | Customer-level net-sales market share |
| [`010_region_share_%_bynetSales.sql`](./010_region_share_%25_bynetSales.sql) | Customer net-sales share within regions |
| [`011_get_top_n_products_per_divison_by_qtysold.sql`](./011_get_top_n_products_per_divison_by_qtysold.sql) | Top products in each division by quantity sold |
| [`012_top_n_markets_in_every_region_by_their_grossSales.sql`](./012_top_n_markets_in_every_region_by_their_grossSales.sql) | Top markets in every region by gross sales |
| [`Market Share.csv`](./Market%20Share.csv) | Exported FY 2021 customer net-sales share sample |
| [`date_seed.csv`](./date_seed.csv) | Sample calendar-date seed data |

---

## Database Tables

The queries use a transactional retail/consumer-electronics schema containing:

| Table / Object | Purpose |
|---|---|
| `fact_sales_monthly` | Monthly product sales, quantity, customer, and fiscal year |
| `fact_gross_price` | Product gross price by fiscal year |
| `fact_pre_invoice_deductions` | Pre-invoice discount percentage by customer and fiscal year |
| `fact_post_invoice_deductions` | Post-invoice deductions by customer, product, and fiscal year |
| `dim_customer` | Customer, market, region, and customer-code details |
| `dim_product` | Product, variant, division, and segment details |
| `dim_date` | Calendar date, fiscal year, and quarter lookup |
| `net_sales` | Final net-sales reporting view |

---

## Query Outputs

### Gross Sales

```sql
gross_sales = sold_quantity * gross_price
```

### Net Invoice Sales

```sql
net_invoice_sales =
    gross_sales * (1 - pre_invoice_discount_percentage)
```

### Net Sales

```sql
net_sales =
    net_invoice_sales - post_invoice_deductions
```

### Percentage Market Share

```sql
market_share_percentage =
    customer_net_sales * 100 / total_net_sales
```

### Regional Market Share

A window function calculates a customer's contribution within its region:

```sql
net_sales_mln * 100 /
    SUM(net_sales_mln) OVER (PARTITION BY region)
```

### Top-N Ranking

`DENSE_RANK()` is used to rank products or markets without skipping rank numbers for tied values:

```sql
DENSE_RANK() OVER (
    PARTITION BY division
    ORDER BY total_quantity DESC
)
```

---

## How to Use This Project

### Prerequisites

- MySQL Server or MySQL-compatible database
- MySQL Workbench or another SQL client
- Access to the AtliQ sales database/dataset

### Setup

1. Create or select the AtliQ database.
2. Load the required fact and dimension tables.
3. Create fiscal-year and quarter user-defined functions if they are not already available.
4. Create the `dim_date` table for fiscal-calendar-based reporting.
5. Create the required pre-invoice, post-invoice, and net-sales views.
6. Open each numbered SQL file and run the relevant query.

Example sequence:

```sql
USE atliq_hardware;

-- Run reporting queries
SOURCE 01_(Croma India product wise sales report for FY 2021 ).sql;
SOURCE 08_TOP ( market ,cusomters,prodcuts)  by net sales.sql;
```

> The repository contains SQL analysis scripts and export samples, but does not include the complete source database dump or database setup script. The table and object names above describe the schema required to execute the queries.

---

## Example Business Analysis

**Identify Croma's FY 2021 product sales**

```sql
WHERE customer_code = 90002002
  AND fiscal_year = 2021;
```

**Identify the top 5 customers**

```sql
SELECT customer,
       ROUND(SUM(nett_sales) / 1000000, 2) AS net_sales_mln
FROM net_sales n
JOIN dim_customer c
  ON c.customer_code = n.customer_code
WHERE fiscalyr = 2021
GROUP BY customer
ORDER BY net_sales_mln DESC
LIMIT 5;
```

**Identify the top 2 markets in every region**

```sql
DENSE_RANK() OVER (
    PARTITION BY region
    ORDER BY gross_sales_mln DESC
)
```

---

## Resume Description

> Analyzed sales, customer, product, gross-price, and discount data using MySQL to deliver fiscal-year reporting and business-performance insights. Built CTE-based and window-function reports for market share, regional contribution, net-sales rankings, and top-N product and market analysis. Optimized fiscal-calendar calculations using lookup tables and reusable views, and created SQL logic for Gold/Silver market classification.

---

## Skills Demonstrated

- MySQL
- Data analysis
- SQL joins
- CTEs
- Window functions
- Ranking and partitioning
- Fiscal-year modeling
- Gross and net sales calculations
- Market-share analysis
- Query optimization
- Views and stored-procedure logic
- Translating business requirements into SQL
- Creating resume-ready analytics reports

---

## Author

**Hardik**

---

## License

This project is intended for learning, portfolio, and resume purposes.
