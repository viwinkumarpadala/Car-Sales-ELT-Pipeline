{{ config(materialized='view') }}

SELECT c.car_type, COUNT(c.car_type) AS NUMBER_OF_SALES, AVG(s.sale_amount) AS AVG_SPENT
from {{  ref('fact_sales')  }} s 
JOIN {{  ref('dim_cars')  }} c 
ON s.car_id=c.car_id
GROUP BY c.car_type
ORDER BY NUMBER_OF_SALES