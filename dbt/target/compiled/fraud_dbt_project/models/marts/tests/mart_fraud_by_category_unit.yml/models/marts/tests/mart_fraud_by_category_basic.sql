-- Fraud statistics by category

with  __dbt__cte__stg_transactions as (

-- Fixture for stg_transactions
select 
    
    cast('2024-01-01 10:00:00' as DateTime)
 as transaction_time, 
    
    cast('M1' as String)
 as merch, 
    
    cast('cat_a' as String)
 as cat_id, 
    
    cast(100.0 as Float64)
 as amount, 
    
    cast('John' as String)
 as name_1, 
    
    cast('Doe' as String)
 as name_2, 
    
    cast('M' as String)
 as gender, 
    
    cast('' as String)
 as street, 
    
    cast('Los Angeles' as String)
 as one_city, 
    
    cast('CA' as String)
 as us_state, 
    
    cast('90001' as String)
 as post_code, 
    
    cast(0.0 as Float64)
 as lat, 
    
    cast(0.0 as Float64)
 as lon, 
    
    cast(0.0 as Float64)
 as population_city, 
    
    cast(0.0 as String)
 as jobs, 
    
    cast(0.0 as Float64)
 as merchant_lat, 
    
    cast(0.0 as Float64)
 as merchant_lon, 
    
    cast(0 as Int32)
 as target, 
    
    cast('small' as String)
 as amount_bucket, 
    
    cast('2024-01-01' as Date)
 as transaction_date, 
    
    cast(10 as UInt8)
 as transaction_hour, 
    
    cast(1 as UInt8)
 as day_of_week
union all
select 
    
    cast('2024-01-01 11:00:00' as DateTime)
 as transaction_time, 
    
    cast('M2' as String)
 as merch, 
    
    cast('cat_a' as String)
 as cat_id, 
    
    cast(200.0 as Float64)
 as amount, 
    
    cast('Alice' as String)
 as name_1, 
    
    cast('Doe' as String)
 as name_2, 
    
    cast('F' as String)
 as gender, 
    
    cast('' as String)
 as street, 
    
    cast('Los Angeles' as String)
 as one_city, 
    
    cast('CA' as String)
 as us_state, 
    
    cast('90001' as String)
 as post_code, 
    
    cast(0.0 as Float64)
 as lat, 
    
    cast(0.0 as Float64)
 as lon, 
    
    cast(0.0 as Float64)
 as population_city, 
    
    cast(0.0 as String)
 as jobs, 
    
    cast(0.0 as Float64)
 as merchant_lat, 
    
    cast(0.0 as Float64)
 as merchant_lon, 
    
    cast(1 as Int32)
 as target, 
    
    cast('medium' as String)
 as amount_bucket, 
    
    cast('2024-01-01' as Date)
 as transaction_date, 
    
    cast(11 as UInt8)
 as transaction_hour, 
    
    cast(1 as UInt8)
 as day_of_week
), transactions as (
    select *
    from `__dbt__cte__stg_transactions`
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