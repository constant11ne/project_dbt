
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      





with validation_errors as (

    select
        us_state
    from `transactions_db`.`mart_fraud_by_state`
    group by us_state
    having count(*) > 1

)

select *
from validation_errors



    ) dbt_internal_test