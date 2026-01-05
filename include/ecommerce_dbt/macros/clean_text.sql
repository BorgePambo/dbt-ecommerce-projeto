-- macros/clean_text.sql
{% macro clean_text(col) %}
upper(trim({{ col }}))
{% endmacro %}
