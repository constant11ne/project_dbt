
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      with sample as (
    select
        toDateTime('2024-01-01 10:00:00') as transaction_time,
        'M1' as merch,
        'cat_a' as cat_id,
        10.0 as amount,
        'John' as name_1,
        'Doe' as name_2,
        'M' as gender,
        'CA' as us_state,
        0 as target
    union all
    select
        toDateTime('2024-01-01 11:00:00'),
        'M2', 'cat_a', 100.0,
        'John', 'Doe', 'M', 'CA', 0
    union all
    select
        toDateTime('2024-01-01 12:00:00'),
        'M3', 'cat_a', 250.0,
        'John', 'Doe', 'M', 'CA', 0
),
staged as (
    select
        merch,
        cat_id,
        amount,
        case
            when amount < 50 then 'small'
            when amount <= 200 then 'medium'
            else 'large'
        end as expected_bucket
    from sample
),
actual as (
    select
        merch,
        cat_id,
        amount,
        
    case
        when amount < 50 then 'small'
        when amount >= 50 and amount < 200 then 'medium'
        else 'large'
    end
 as amount_bucket
    from staged
)
select *
from actual a
join staged s using (merch, cat_id, amount)
where a.amount_bucket != s.expected_bucket
    ) dbt_internal_test