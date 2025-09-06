{{ config(materialized='view') }}

SELECT p.payment_mode, COUNT(p.payment_mode) AS NUMBER_OF_PAYMENTS, SUM(P.payment_amount) AS sum
from {{  ref('fact_payments')  }} p
GROUP BY p.payment_mode