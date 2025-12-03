with  __dbt__cte__raw_transactions as (

-- Fixture for raw_transactions
select 
    
    cast('2024-01-01 10:00:00' as DateTime)
 as transaction_time, 
    
    cast('M1' as String)
 as merch, 
    
    cast('cat_a' as String)
 as cat_id, 
    
    cast(10.0 as Float64)
 as amount, 
    
    cast('John' as String)
 as name_1, 
    
    cast('Doe' as String)
 as name_2, 
    
    cast('M' as String)
 as gender, 
    
    cast('' as String)
 as street, 
    
    cast('' as String)
 as one_city, 
    
    cast('CA' as String)
 as us_state, 
    
    cast('' as String)
 as post_code, 
    
    cast(0.0 as Float64)
 as lat, 
    
    cast(0.0 as Float64)
 as lon, 
    
    cast(0.0 as Int64)
 as population_city, 
    
    cast(0.0 as String)
 as jobs, 
    
    cast(0.0 as Float64)
 as merchant_lat, 
    
    cast(0.0 as Float64)
 as merchant_lon, 
    
    cast(0 as Int32)
 as target
union all
select 
    
    cast('2024-01-01 11:00:00' as DateTime)
 as transaction_time, 
    
    cast('M2' as String)
 as merch, 
    
    cast('cat_b' as String)
 as cat_id, 
    
    cast(100.0 as Float64)
 as amount, 
    
    cast('Jane' as String)
 as name_1, 
    
    cast('Doe' as String)
 as name_2, 
    
    cast('F' as String)
 as gender, 
    
    cast('' as String)
 as street, 
    
    cast('' as String)
 as one_city, 
    
    cast('NY' as String)
 as us_state, 
    
    cast('' as String)
 as post_code, 
    
    cast(0.0 as Float64)
 as lat, 
    
    cast(0.0 as Float64)
 as lon, 
    
    cast(0.0 as Int64)
 as population_city, 
    
    cast(0.0 as String)
 as jobs, 
    
    cast(0.0 as Float64)
 as merchant_lat, 
    
    cast(0.0 as Float64)
 as merchant_lon, 
    
    cast(0 as Int32)
 as target
union all
select 
    
    cast('2024-01-01 12:00:00' as DateTime)
 as transaction_time, 
    
    cast('M3' as String)
 as merch, 
    
    cast('cat_c' as String)
 as cat_id, 
    
    cast(500.0 as Float64)
 as amount, 
    
    cast('Bob' as String)
 as name_1, 
    
    cast('Smith' as String)
 as name_2, 
    
    cast('M' as String)
 as gender, 
    
    cast('' as String)
 as street, 
    
    cast('' as String)
 as one_city, 
    
    cast('TX' as String)
 as us_state, 
    
    cast('' as String)
 as post_code, 
    
    cast(0.0 as Float64)
 as lat, 
    
    cast(0.0 as Float64)
 as lon, 
    
    cast(0.0 as Int64)
 as population_city, 
    
    cast(0.0 as String)
 as jobs, 
    
    cast(0.0 as Float64)
 as merchant_lat, 
    
    cast(0.0 as Float64)
 as merchant_lon, 
    
    cast(1 as Int32)
 as target
), source as (
    select
        *,
        toDateTime(transaction_time) as transaction_dt
    from `__dbt__cte__raw_transactions`
),

renamed as (
    select
        transaction_dt as transaction_time,
        merch,
        cat_id,
        cast(amount as Float64) as amount,
        name_1,
        name_2,
        gender,
        street,
        one_city,
        us_state,
        post_code,
        cast(lat as Float64) as lat,
        cast(lon as Float64) as lon,
        cast(population_city as Float64) as population_city,
        jobs,
        cast(merchant_lat as Float64) as merchant_lat,
        cast(merchant_lon as Float64) as merchant_lon,
        target,

        
    case
        when amount < 50 then 'small'
        when amount >= 50 and amount < 200 then 'medium'
        else 'large'
    end
 as amount_bucket,

        toDate(transaction_dt) as transaction_date,
        toHour(transaction_dt) as transaction_hour,
        toDayOfWeek(transaction_dt) as day_of_week
    from source
)

select
    transaction_time,
    merch,
    cat_id,
    amount,
    name_1,
    name_2,
    gender,
    street,
    one_city,
    us_state,
    post_code,
    lat,
    lon,
    population_city,
    jobs,
    merchant_lat,
    merchant_lon,
    target,
    amount_bucket,
    transaction_date,
    transaction_hour,
    day_of_week
from renamed