{% macro clean_text(col) %}
TRIM(UPPER({{ col }}))
{% endmacro %}