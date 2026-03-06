# Star Schema Design – Ecommerce Dataset

## Overview

This project implements a **Star Schema** for an Ecommerce dataset to enable efficient analytical queries. The schema consists of one central **fact table** and multiple **dimension tables** that describe the business entities.

The design helps improve query performance and simplifies analytical reporting.

---

## Star Schema Structure

The schema contains the following tables:

### Fact Table

**fact_orders**

Stores transactional data related to orders.

Columns:

- order_id (Primary Key)
- customer_id (Foreign Key)
- product_id (Foreign Key)
- order_date (Foreign Key)
- quantity
- price
- total_sales

This table records the measurable events of the business.

---

### Dimension Tables

#### dim_customer

Stores customer-related information.

Columns:

- customer_id (Primary Key)
- customer_name
- customer_email
- customer_city
- customer_country

---

#### dim_product

Stores product details.

Columns:

- product_id (Primary Key)
- product_name
- category
- price

---

#### dim_date

Stores date-related attributes to enable time-based analysis.

Columns:

- order_date (Primary Key)
- year
- month
- day
- quarter

---

## Why Star Schema?

Star schema is commonly used in **data warehouses** because it provides:

1. **Fast query performance**
   - Queries require fewer joins.

2. **Simpler data model**
   - Easy for analysts and BI tools to understand.

3. **Efficient aggregation**
   - Fact tables store metrics that can be quickly summarized.

4. **Better support for OLAP queries**
   - Ideal for reporting and dashboard analytics.

---

## Why Not Snowflake Schema?

Snowflake schema normalizes dimension tables into multiple related tables.

Although this reduces data redundancy, it introduces several drawbacks:

- More joins are required
- Query performance may decrease
- Data models become harder to understand

For analytical workloads, **Star Schema is usually preferred because it prioritizes query speed and simplicity**.

---

## Example Analytical Query

Example: Monthly Revenue

```sql
SELECT
    d.year,
    d.month,
    SUM(f.total_sales) AS revenue
FROM fact_orders f
JOIN dim_date d
ON f.order_date = d.order_date
GROUP BY d.year, d.month
ORDER BY d.year, d.month;