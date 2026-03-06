CREATE TABLE dim_customer AS
SELECT DISTINCT
    customer_id,
    customer_name,
    customer_email,
    customer_city,
    customer_country
FROM processed_orders;