
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select merch
from `transactions_db`.`mart_merchant_analytics`
where merch is null



    ) dbt_internal_test