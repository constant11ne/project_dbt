





with validation_errors as (

    select
        cat_id
    from `transactions_db`.`mart_fraud_by_category`
    group by cat_id
    having count(*) > 1

)

select *
from validation_errors


