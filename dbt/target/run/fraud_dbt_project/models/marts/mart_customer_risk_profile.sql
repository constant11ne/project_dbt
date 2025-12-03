
  
    
    
    
        
        insert into `transactions_db`.`mart_customer_risk_profile__dbt_backup`
        ("customer_id", "total_transactions", "fraud_transactions", "total_amount", "avg_amount", "fraud_rate", "risk_level")-- Risk profiling for customers based on fraud rate and average spend

with customers as (
    select
        *,
        concat(name_1, '-', name_2) as customer_id
    from `transactions_db`.`stg_transactions`
),

customer_metrics as (
    select
        customer_id,
        count() as total_transactions,
        sum(target) as fraud_transactions,
        sum(amount) as total_amount,
        avg(amount) as avg_amount,
        sum(target) * 100.0 / count() as fraud_rate
    from customers
    group by
        customer_id
),

risk_segmented as (
    select
        customer_id,
        total_transactions,
        fraud_transactions,
        total_amount,
        avg_amount,
        fraud_rate,
        case
            when fraud_rate > 10 or avg_amount > 500 then 'HIGH'
            when fraud_rate > 3 or avg_amount > 200 then 'MEDIUM'
            else 'LOW'
        end as risk_level
    from customer_metrics
)

select
    customer_id,
    total_transactions,
    fraud_transactions,
    total_amount,
    avg_amount,
    fraud_rate,
    risk_level
from risk_segmented
  