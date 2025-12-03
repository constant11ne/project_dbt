





with validation_errors as (

    select
        customer_id
    from `transactions_db`.`mart_customer_risk_profile`
    group by customer_id
    having count(*) > 1

)

select *
from validation_errors


