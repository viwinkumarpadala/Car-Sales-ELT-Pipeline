{{ config(materialized='view') }}

SELECT c.customer_city, COUNT(c.customer_city) AS NUMBER_OF_SALES, avg(s.sale_amount) AS AVG_SPENT 
FROM {{ ref('fact_sales') }} s 
INNER JOIN {{ ref('dim_customers') }} c 
ON s.customer_id = c.customer_id
GROUP BY c.customer_city
ORDER BY NUMBER_OF_SALES DESC