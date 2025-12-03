
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      with src as (
    select *
    from `transactions_db`.`stg_transactions`
    where cat_id = 'cat_a'
),
mart as (
    select *
    from `transactions_db`.`mart_fraud_by_category`
    where cat_id = 'cat_a'
)

select *
from (
    -- total_transactions
    select
        'total_transactions' as metric,
        toFloat64( (select total_transactions from mart) ) as mart_val,
        toFloat64( (select count() from src) )          as expected_val

    union all

    -- fraud_transactions
    select
        'fraud_transactions' as metric,
        toFloat64( (select fraud_transactions from mart) )           as mart_val,
        toFloat64( (select countIf(target = 1) from src) )           as expected_val

    union all

    -- total_amount
    select
        'total_amount' as metric,
        toFloat64( (select total_amount from mart) )                 as mart_val,
        toFloat64( (select sum(amount) from src) )                   as expected_val

    union all

    -- fraud_amount
    select
        'fraud_amount' as metric,
        toFloat64( (select fraud_amount from mart) )                 as mart_val,
        toFloat64( (select sumIf(amount, target = 1) from src) )     as expected_val

    union all

    -- fraud_rate (в процентах)
    select
        'fraud_rate' as metric,
        toFloat64( (select fraud_rate from mart) )                   as mart_val,
        toFloat64((
            select
                100.0 * countIf(target = 1) / nullIf(count(), 0)
            from src
        )) as expected_val
) t
where mart_val != expected_val
    ) dbt_internal_test