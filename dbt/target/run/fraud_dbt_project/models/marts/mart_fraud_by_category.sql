
  
    
    
    
        
        insert into `transactions_db`.`mart_fraud_by_category__dbt_backup`
        ("cat_id", "total_transactions", "fraud_transactions", "total_amount", "fraud_amount", "fraud_rate")-- Fraud statistics by category

with transactions as (
    select *
    from `transactions_db`.`stg_transactions`
),

category_metrics as (
    select
        cat_id,
        count() as total_transactions,
        sum(target) as fraud_transactions,
        sum(amount) as total_amount,
        sum(case when target = 1 then amount else 0 end) as fraud_amount,
        sum(target) * 100.0 / count() as fraud_rate
    from transactions
    group by
        cat_id
)

select
    cat_id,
    total_transactions,
    fraud_transactions,
    total_amount,
    fraud_amount,
    fraud_rate
from category_metrics
  