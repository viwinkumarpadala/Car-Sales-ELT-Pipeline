{{ config(materialized='view') }}

SELECT s.sale_id, c.customer_id,c.customer_name, s.sale_date,s.sale_amount 
FROM {{ ref('fact_sales') }} s  
JOIN {{ ref('dim_customers') }} c
ON s.customer_id=c.customer_id