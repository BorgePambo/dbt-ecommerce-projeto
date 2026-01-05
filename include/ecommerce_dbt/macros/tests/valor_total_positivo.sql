{% test valor_total_positivo(model, column_name) %}

-- Seleciona os pedidos que violam a regra
SELECT *
FROM {{ model }}
WHERE {{ column_name }} <= 0

{% endtest %}
