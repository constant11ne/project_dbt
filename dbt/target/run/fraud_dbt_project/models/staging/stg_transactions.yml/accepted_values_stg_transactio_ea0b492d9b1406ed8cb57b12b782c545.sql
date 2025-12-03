
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

with all_values as (

    select
        amount_bucket as value_field,
        count(*) as n_records

    from `transactions_db`.`stg_transactions`
    group by amount_bucket

)

select *
from all_values
where value_field not in (
    'small','medium','large'
)



    ) dbt_internal_test