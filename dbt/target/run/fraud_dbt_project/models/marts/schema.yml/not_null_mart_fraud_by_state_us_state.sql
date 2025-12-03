
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select us_state
from `transactions_db`.`mart_fraud_by_state`
where us_state is null



    ) dbt_internal_test