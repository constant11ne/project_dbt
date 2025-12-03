-- Fails if any transactions have negative amounts

select *
from {{ ref('stg_transactions') }}
where amount < 0