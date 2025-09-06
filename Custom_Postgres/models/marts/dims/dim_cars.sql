{{ config(materialized='table') }}

SELECT DISTINCT
    c.car_id,
    c.car_manufacturer,
    c.car_model,
    c.car_type,
    c.car_manufactured_year,
    c.car_price
FROM {{ ref('stg_cars') }} c