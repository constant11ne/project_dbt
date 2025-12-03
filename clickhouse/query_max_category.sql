WITH
    sums AS (
        SELECT
            us_state,
            cat_id,
            SUM(amount) AS total_amount
        FROM transactions
        GROUP BY us_state, cat_id
    )
SELECT
    us_state,
    argMax(cat_id, total_amount) AS top_category,
    max(total_amount) AS max_total_amount
FROM sums
GROUP BY us_state
ORDER BY us_state;