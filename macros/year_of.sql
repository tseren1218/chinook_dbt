{# Year part of a date. SQL Server has no EXTRACT(), everyone else does. #}
{% macro year_of(column_name) %}
    {{ return(adapter.dispatch('year_of')(column_name)) }}
{% endmacro %}

{% macro default__year_of(column_name) -%}
    extract(year from {{ column_name }})
{%- endmacro %}

{% macro sqlserver__year_of(column_name) -%}
    year({{ column_name }})
{%- endmacro %}
