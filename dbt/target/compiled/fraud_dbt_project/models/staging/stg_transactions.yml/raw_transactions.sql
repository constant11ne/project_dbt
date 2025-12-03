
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