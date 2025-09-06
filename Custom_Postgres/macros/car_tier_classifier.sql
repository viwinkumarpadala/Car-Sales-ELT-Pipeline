{% macro car_tier_classifier(column_name) %}
    CASE
        WHEN {{ column_name }} >= 10000000 THEN 'EXPENSIVE'
        WHEN {{ column_name }} >= 5000000 THEN 'AVERAGE'
        WHEN {{ column_name }} >= 0 THEN 'AFFORDABLE'
        ELSE 'UNKNOWN'
    END
{% endmacro %}