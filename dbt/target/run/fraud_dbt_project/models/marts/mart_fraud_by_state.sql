
  
    
    
    
        
        insert into `transactions_db`.`mart_fraud_by_state__dbt_backup`
        ("us_state", "total_transactions", "fraud_transactions", "total_amount", "fraud_amount", "fraud_rate", "unique_customers", "unique_merchants")-- Fraud statistics by state with unique customer and merchant counts

with transactions as (
    select *
    from `transactions_db`.`stg_transactions`
),

state_metrics as (
    select
        us_state,
        count() as total_transactions,
        sum(target) as fraud_transactions,
        sum(amount) as total_amount,
        sum(case when target = 1 then amount else 0 end) as fraud_amount,
        sum(target) * 100.0 / count() as fraud_rate,
        countDistinct(concat(name_1, '-', name_2)) as unique_customers,
        countDistinct(merch) as unique_merchants
    from transactions
    group by
        us_state
)

select
    us_state,
    total_transactions,
    fraud_transactions,
    total_amount,
    fraud_amount,
    fraud_rate,
    unique_customers,
    unique_merchants
from state_metrics
  