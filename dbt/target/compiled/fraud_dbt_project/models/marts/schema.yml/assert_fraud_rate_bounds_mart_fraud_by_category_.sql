
    select
        *
    from `transactions_db`.`mart_fraud_by_category`
    where fraud_rate < 0
       or fraud_rate > 100
