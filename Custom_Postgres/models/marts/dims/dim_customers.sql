{{ config(materialized='table') }}

SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.customer_city,
    c.customer_age
FROM {{ ref('stg_customers') }} c