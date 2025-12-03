
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      





with validation_errors as (

    select
        merch
    from `transactions_db`.`mart_merchant_analytics`
    group by merch
    having count(*) > 1

)

select *
from validation_errors



    ) dbt_internal_test