
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      -- Fails if fraud_rate is outside 0 to 100 percent

select *
from `transactions_db`.`mart_fraud_by_category`
where fraud_rate < 0 or fraud_rate > 100
    ) dbt_internal_test