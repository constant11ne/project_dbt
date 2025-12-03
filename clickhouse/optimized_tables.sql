CREATE TABLE IF NOT EXISTS transactions_optimized (
    transaction_time DateTime,
    merch LowCardinality(String),
    cat_id LowCardinality(String),
    amount Decimal(18, 4),
    name_1 LowCardinality(String),
    name_2 LowCardinality(String),
    gender LowCardinality(String),
    street String,
    one_city LowCardinality(String),
    us_state LowCardinality(String),
    post_code String,
    lat Float64,
    lon Float64,
    population_city Int64,
    jobs LowCardinality(String),
    merchant_lat Float64,
    merchant_lon Float64,
    target Int8
) ENGINE = MergeTree
PARTITION BY toYYYYMM(transaction_time)
ORDER BY (us_state, cat_id, transaction_time)
SAMPLE BY us_state;