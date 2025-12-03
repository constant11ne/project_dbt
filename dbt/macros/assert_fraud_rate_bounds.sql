{% test assert_fraud_rate_bounds(model) %}
    select
        *
    from {{ model }}
    where fraud_rate < 0
       or fraud_rate > 100
{% endtest %}
