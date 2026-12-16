{% test positive_value(model, column_name)%}
SELECT *
FROM {{model}}
WHERE TRY_CAST({{column_name}} as DECIMAL(10,2)) <=0
{% endtest %}