{% macro round_number(column, decimals=2) %}
    ROUND({{ column }}, {{ decimals }})
{% endmacro %}
