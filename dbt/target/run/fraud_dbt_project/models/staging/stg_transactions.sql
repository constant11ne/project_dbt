
  
    
    
    
        
        insert into `transactions_db`.`stg_transactions__dbt_backup`
        ("transaction_time", "merch", "cat_id", "amount", "name_1", "name_2", "gender", "street", "one_city", "us_state", "post_code", "lat", "lon", "population_city", "jobs", "merchant_lat", "merchant_lon", "target", "amount_bucket", "transaction_date", "transaction_hour", "day_of_week")with source as (
    select
        *,
        toDateTime(transaction_time) as transaction_dt
    from `transactions_db`.`transactions`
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
  