{% macro capitalize_text(col) %}
initcap(trim({{ col }}))
{% endmacro %}
