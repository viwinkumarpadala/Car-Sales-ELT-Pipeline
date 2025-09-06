{{ config(materialized='table') }}

SELECT
    s.sale_id,
    s.sale_date,
    s.sale_amount,
    s.car_id,
    s.customer_id
FROM {{ ref('stg_sales') }} s