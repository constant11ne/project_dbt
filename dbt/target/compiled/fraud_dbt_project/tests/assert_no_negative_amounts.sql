-- Fails if any transactions have negative amounts

select *
from `transactions_db`.`stg_transactions`
where amount < 0