





with validation_errors as (

    select
        us_state
    from `transactions_db`.`mart_fraud_by_state`
    group by us_state
    having count(*) > 1

)

select *
from validation_errors


