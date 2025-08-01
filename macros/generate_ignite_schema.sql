{% macro generate_ignite_schema(model_name, ignite_table_name) %}
    {% set columns = adapter.get_columns_in_relation(ref(model_name)) %}

    {% set ddl %}
        CREATE TABLE IF NOT EXISTS ignite.public.{{ ignite_table_name }} (
            {% for col in columns %}
                {{ col.column }} {{ col.dtype }}{% if not loop.last %},{% endif %}
            {% endfor %}
        );
    {% endset %}

    {{ log("Executing Ignite DDL:\n" ~ ddl, info=True) }}
    
    {% do run_query(ddl) %}

    {{ return(ddl) }}
{% endmacro %}
