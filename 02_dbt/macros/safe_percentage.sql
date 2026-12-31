{% macro safe_percentage(numerator, denominator) %}

    round(
        100.0 * ({{ numerator }})
        / nullif(({{ denominator }}), 0),
        2
    )

{% endmacro %}