
  
    
    
    
        
        insert into `transactions_db`.`mart_hourly_fraud_pattern__dbt_backup`
        ("day_of_week", "transaction_hour", "total_transactions", "total_amount", "fraud_transactions", "fraud_rate")-- Fraud patterns aggregated by day of week and hour of day

with transactions as (
    select *
    from `transactions_db`.`stg_transactions`
),

hourly_metrics as (
    select
        day_of_week,
        transaction_hour,
        count() as total_transactions,
        sum(amount) as total_amount,
        sum(target) as fraud_transactions,
        sum(target) * 100.0 / count() as fraud_rate
    from transactions
    group by
        day_of_week,
        transaction_hour
)

select
    day_of_week,
    transaction_hour,
    total_transactions,
    total_amount,
    fraud_transactions,
    fraud_rate
from hourly_metrics
  