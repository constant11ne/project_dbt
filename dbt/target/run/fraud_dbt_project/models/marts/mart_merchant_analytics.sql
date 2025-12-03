
  
    
    
    
        
        insert into `transactions_db`.`mart_merchant_analytics__dbt_backup`
        ("merch", "total_transactions", "total_amount", "fraud_transactions", "fraud_rate", "p95_amount", "suspicious_flag")-- Analytics by merchant including suspicious flag

with transactions as (
    select *
    from `transactions_db`.`stg_transactions`
),

global_stats as (
    select
        quantileExactHigh(0.95)(amount) as global_p95
    from transactions
),

merchant_metrics as (
    select
        merch,
        count() as total_transactions,
        sum(amount) as total_amount,
        sum(target) as fraud_transactions,
        sum(target) * 100.0 / count() as fraud_rate,
        quantileExactHigh(0.95)(amount) as p95_amount
    from transactions
    group by
        merch
),

final as (
    select
        m.merch,
        m.total_transactions,
        m.total_amount,
        m.fraud_transactions,
        m.fraud_rate,
        m.p95_amount,
        case
            when m.fraud_rate > 5 or m.p95_amount > g.global_p95 then 1
            else 0
        end as suspicious_flag
    from merchant_metrics m
    cross join global_stats g
)

select
    merch,
    total_transactions,
    total_amount,
    fraud_transactions,
    fraud_rate,
    p95_amount,
    suspicious_flag
from final
  