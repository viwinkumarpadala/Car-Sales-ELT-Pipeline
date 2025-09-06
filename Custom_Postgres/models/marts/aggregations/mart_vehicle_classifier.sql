{{ config(materialized='view') }}

SELECT car_manufacturer, car_model, car_type, {{ car_tier_classifier('car_price') }} AS PRICE_TIER
from {{  ref('dim_cars')  }}