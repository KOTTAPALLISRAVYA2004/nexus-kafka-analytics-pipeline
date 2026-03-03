{% macro surrogate_key(cols) %}
MD5(CONCAT({{ cols | join(",") }}))
{% endmacro %}
 