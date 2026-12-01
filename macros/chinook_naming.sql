{# Naming convention of the raw Chinook tables for the current adapter: 'pascal' or 'snake'. #}
{% macro chinook_naming() %}
    {{ return(var('chinook_naming', {}).get(target.type, 'pascal')) }}
{% endmacro %}


{#
    Renders a raw Chinook column name in the convention used by the current adapter.
    Write it in PascalCase:  {{ chinook_col('AlbumId') }}  ->  AlbumId | album_id
#}
{% macro chinook_col(column_name) %}
    {%- if chinook_naming() == 'snake' -%}
        {{ modules.re.sub('([a-z0-9])([A-Z])', '\\1_\\2', column_name) | lower }}
    {%- else -%}
        {{ column_name }}
    {%- endif -%}
{% endmacro %}
