
  
    
    
    
        
        insert into `transactions_db`.`mart_daily_state_metrics__dbt_backup`
        ("transaction_date", "us_state", "total_transactions", "total_amount", "avg_amount", "p95_amount", "large_transactions", "large_share")-- Daily metrics per state

with transactions as (
    select *
    from `transactions_db`.`stg_transactions`
),

daily_metrics as (
    select
        transaction_date,
        us_state,
        count() as total_transactions,
        sum(amount) as total_amount,
        avg(amount) as avg_amount,
        quantileExactHigh(0.95)(amount) as p95_amount,
        sum(case when amount_bucket = 'large' then 1 else 0 end) as large_transactions,
        sum(case when amount_bucket = 'large' then 1 else 0 end) / count() as large_share
    from transactions
    group by
        transaction_date,
        us_state
)

select
    transaction_date,
    us_state,
    total_transactions,
    total_amount,
    avg_amount,
    p95_amount,
    large_transactions,
    large_share
from daily_metrics
  