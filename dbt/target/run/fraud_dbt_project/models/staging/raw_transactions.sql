
  
    
    
    
        
        insert into `transactions_db`.`raw_transactions__dbt_backup`
        ("transaction_time", "merch", "cat_id", "amount", "name_1", "name_2", "gender", "street", "one_city", "us_state", "post_code", "lat", "lon", "population_city", "jobs", "merchant_lat", "merchant_lon", "target")-- models/staging/raw_transactions.sql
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
    target
from `transactions_db`.`transactions`
  