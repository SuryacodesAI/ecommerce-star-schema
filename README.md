# Ecommerce Star Schema Data Warehouse

## Project Overview

This project demonstrates how to design a **Star Schema Data Warehouse** for an Ecommerce dataset.  
The goal is to transform raw transactional data into a structured schema suitable for analytics.

The project includes:

- Data cleaning using Python
- Creation of dimension and fact tables
- SQL scripts for schema creation
- Star schema diagram
- Analytical queries

---

## Dataset

The dataset contains ecommerce transactions with the following fields:

- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

---

## Star Schema Design

![Star Schema](diagrams/star_schema_design.png)

The schema contains:

### Fact Table

**fact_orders**

| Column | Description |
|------|-------------|
| order_id | Unique order identifier |
| customer_id | Customer reference |
| product_id | Product reference |
| order_date | Date of order |
| quantity | Quantity purchased |
| price | Unit price |
| total_sales | Quantity × Price |

---

### Dimension Tables

#### dim_customer

- customer_id
- customer_country

#### dim_product

- product_id
- product_name
- price

#### dim_date

- order_date
- year
- month
- day
- quarter

---

## Why Star Schema?

Star schema is commonly used in **data warehouses** because:

- Queries run faster
- Data model is simple
- Easier for analysts and BI tools
- Optimized for OLAP analytics

---

## Why Not Snowflake Schema?

Snowflake schema normalizes dimension tables further into multiple tables.

Drawbacks include:

- More joins
- More complex queries
- Harder to understand

Star schema prioritizes **query performance and simplicity**, which makes it ideal for analytics.

---

## Project Structure


project/
│
├── data/
│ ├── raw/
│ └── processed/
│
├── diagrams/
│ └── star_schema_design.png
│
├── docs/
│ └── star_schema_explanation.md
│
├── notebooks/
│ └── data_cleaning.ipynb
│
├── sql/
│ ├── create_dim_customer.sql
│ ├── create_dim_product.sql
│ ├── create_dim_date.sql
│ ├── create_fact_orders.sql
│ └── star_schema_queries.sql
│
├── README.md
├── requirements.txt
└── .gitignore


---

## Technologies Used

- Python
- Pandas
- SQL
- Jupyter Notebook

---

## Example Analytical Query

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

This query calculates monthly revenue.

Conclusion

This project demonstrates the full workflow of building a data warehouse star schema, including:

Data cleaning

Dimension modeling

Fact table design

Analytical SQL queries