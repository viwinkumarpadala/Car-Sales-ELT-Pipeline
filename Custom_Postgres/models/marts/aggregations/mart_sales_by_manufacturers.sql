{{ config(materialized='view') }}

SELECT c.car_manufacturer, c.car_model, COUNT(DISTINCT c.car_model) AS MODELS_SOLD 
from {{ ref('fact_sales') }} s 
JOIN {{ ref('dim_cars') }} c 
ON s.car_id=c.car_id
GROUP BY c.car_manufacturer, c.car_model
ORDER BY c.car_manufacturer, c.car_model