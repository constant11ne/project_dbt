
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      -- Fails if any transactions have negative amounts

select *
from `transactions_db`.`stg_transactions`
where amount < 0
    ) dbt_internal_test