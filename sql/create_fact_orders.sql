CREATE TABLE fact_orders AS
SELECT
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    price,
    quantity * price AS total_sales
FROM processed_orders;