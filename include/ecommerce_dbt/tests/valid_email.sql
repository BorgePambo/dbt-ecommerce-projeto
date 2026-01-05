{% test valid_email(model, column_name) %}

WITH invalid_emails AS (
    SELECT 
        {{ column_name }}
    FROM {{ model }}
    WHERE {{ column_name }} IS NOT NULL
      AND {{ column_name }} NOT LIKE '%_@__%.__%'
)
SELECT *
FROM invalid_emails

{% endtest %}
