{% macro amount_bucket(amount) %}
    case
        when {{ amount }} < 50 then 'small'
        when {{ amount }} >= 50 and {{ amount }} < 200 then 'medium'
        else 'large'
    end
{% endmacro %}