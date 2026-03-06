CREATE TABLE dim_product AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    price
FROM processed_orders;