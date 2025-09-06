{{ config(materialized='table') }}

SELECT
    p.payment_id,
    p.sale_id,
    p.payment_mode,
    p.payment_date,
    p.payment_amount
FROM {{ ref('stg_payments') }} p