-- 1️⃣ Total Revenue
SELECT
    SUM(total_sales) AS total_revenue
FROM fact_orders;


-- 2️⃣ Revenue by Product
SELECT
    p.product_name,
    SUM(f.total_sales) AS revenue
FROM fact_orders f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;


-- 3️⃣ Revenue by Customer
SELECT
    c.customer_name,
    SUM(f.total_sales) AS revenue
FROM fact_orders f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY revenue DESC;


-- 4️⃣ Monthly Revenue
SELECT
    d.year,
    d.month,
    SUM(f.total_sales) AS monthly_revenue
FROM fact_orders f
JOIN dim_date d
ON f.order_date = d.order_date
GROUP BY d.year, d.month
ORDER BY d.year, d.month;


-- 5️⃣ Top 10 Best Selling Products
SELECT
    p.product_name,
    SUM(f.quantity) AS total_units_sold
FROM fact_orders f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 10;


-- 6️⃣ Sales by Product Category
SELECT
    p.category,
    SUM(f.total_sales) AS category_revenue
FROM fact_orders f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- 7️⃣ Orders per Customer
SELECT
    c.customer_name,
    COUNT(f.order_id) AS total_orders
FROM fact_orders f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;