





with validation_errors as (

    select
        merch
    from `transactions_db`.`mart_merchant_analytics`
    group by merch
    having count(*) > 1

)

select *
from validation_errors


