# Семинар 9 — dbt поверх ClickHouse (fraud detection)

Проект ДЗ по Семинару 9: поверх таблицы `transactions_db.transactions` из предыдущего ДЗ (ClickHouse + Kafka) построен
нормальный dbt-проект со слоями, витринами, тестами итд.

---

## Makefile и один(два) `make all`

### Корневая часть

В корне репозитория у нас есть готовый Makefile, и через единственный вызов

```bash
make all
```

мы делаем сразу всё что написано ниже: поднимаем ClickHouse + Kafka + Zookeeper и заливаем данные в ClickHouse,
затем (автоматически через тот же make) переходим в директорию dbt и запускаем `make all` уже там (ниже расписал подробнее что происходит)

```bash
docker compose up -d clickhouse kafka zookeeper

docker compose run --rm producer
```

После этого в ClickHouse есть таблица `transactions_db.transactions`.

### dbt-часть (внутри `dbt/`)

Дальше всё крутится вокруг `Makefile` в каталоге `dbt/`.

`make all` под капотом создает окружение со всеми требованиями и делает:

1. `dbt deps`
   *тянем пакеты (`dbt_utils`, `dbt_date`, `dbt_expectations`) в `dbt_packages/`.*
2. `dbt seed`
   *загружаем seed-таблицу `states` в `transactions_db.states`.*
3. `dbt run`
   *строим все модели: `stg_transactions` + 6 витрин в `transactions_db.*`.*
4. `dbt test`
   *прогоняем все тесты — **PASS=38, ERROR=0***.
5. `dbt docs`: `dbt docs generate` + `dbt docs serve`

То есть для dbt-части так же хватает одного `make all` в каталоге `dbt/`, если ClickHouse уже поднят и заполнен.

После этого открывается веб-интерфейс dbt Docs, где:

* видно DAG со слоями `staging` и `marts`,
* есть описания моделей и колонок из `schema.yml`.

---

## Скриншоты

![dbt DAG](imgs/DAG.png)

![dbt test output](imgs/test.png)

---

## Что тут вообще происходит

```text
Kafka → ClickHouse (transactions_db.transactions) → dbt: source → staging → marts
```

* Из корня репозитория `docker-compose` поднимает ClickHouse + Kafka + Zookeeper.
* Продюсер (`producer/kafka_producer.py`) один раз читает `data/train.csv` и заливает данные в
  `transactions_db.transactions`.
* Дальше в каталоге `dbt/` dbt строит `stg_transactions` и 6 витрин `mart_*` поверх него.

---

## Стек и версии

* **ClickHouse**: `clickhouse/clickhouse-server:latest` (25.11.x).
* **dbt-core**: `1.8.0`
* **dbt-clickhouse**: `1.8.0`
* Пакеты dbt:

    * `dbt-labs/dbt_utils`
    * `calogica/dbt_date`
    * `calogica/dbt_expectations`
* Отдельная venv под dbt: `dbt/.venv_dbt`.

---

## Задания по пунктам

**1.)**

* Есть свой макрос `amount_bucket` и он реально используется.
* Подключены пакеты `dbt_utils` и `dbt_date`.
* `schema.yml` с нормальными описаниями и базовыми тестами (`not_null`, `accepted_values`, уникальность).

**2.)**

* Используется `dbt_expectations` в data tests.
* Есть singular tests в `tests/`:

    * `assert_no_negative_amounts.sql`
    * `assert_fraud_rate_bounds.sql`

**3.)**

* Реализованы все 6 витрин (`mart_daily_state_metrics`, `mart_fraud_by_category`, `mart_fraud_by_state`,
  `mart_customer_risk_profile`, `mart_hourly_fraud_pattern`, `mart_merchant_analytics`).
* Настроен `sqlfluff` под ClickHouse.
* Есть `.pre-commit-config.yaml` с хуками `sqlfluff-lint` и `sqlfluff-fix`.
* `Makefile` даёт один вход: `make all` прогоняет весь dbt-пайплайн.

---

## Структура проекта

```text
project_dbt/
├── docker-compose.yml
├── clickhouse/
│   ├── create_tables.sql
│   ├── optimized_tables.sql
│   └── init_users.sql
├── data/
│   └── train.csv
├── producer/
│   └── kafka_producer.py
└── dbt/
    ├── dbt_project.yml
    ├── packages.yml
    ├── profiles.yml
    ├── Makefile
    ├── .sqlfluff
    ├── .pre-commit-config.yaml
    ├── seeds/
    │   └── states.csv
    ├── macros/
    │   └── amount_bucket.sql
    ├── models/
    │   ├── sources/sources.yml
    │   ├── staging/
    │   │   ├── stg_transactions.sql
    │   │   └── stg_transactions.yml
    │   └── marts/
    │       ├── mart_daily_state_metrics.sql
    │       ├── mart_fraud_by_category.sql
    │       ├── mart_fraud_by_state.sql
    │       ├── mart_customer_risk_profile.sql
    │       ├── mart_hourly_fraud_pattern.sql
    │       ├── mart_merchant_analytics.sql
    │       └── schema.yml
    └── tests/
        ├── assert_no_negative_amounts.sql
        └── assert_fraud_rate_bounds.sql
```

---

## Модель данных

### Source-слой

`models/sources/sources.yml`:

* Описан `source('transactions_db', 'transactions')`.
* Прописаны все колонки из задания:
  `transaction_time`, `merch`, `cat_id`, `amount`,
  `name_1`, `name_2`, `gender`, `us_state`,
  `lat`, `lon`, `merchant_lat`, `merchant_lon`, `target`.
* Тесты на source:
    * `not_null` на ключевых полях (`transaction_time`, `merch`, `cat_id`, `amount`, `us_state`, `target`);
    * `accepted_values` для `gender` (`M`, `F`);
    * `accepted_values` для `target` (`0`, `1`).

### Staging: `stg_transactions`

`stg_transactions.sql`:

* Читаем `source('transactions_db', 'transactions')`.
* Приводим типы и добавляем поля:
    * `transaction_date` (`toDate(transaction_time)`);
    * `transaction_hour`;
    * `day_of_week`;
    * `amount_bucket` через макрос `amount_bucket`;
    * флаг крупной транзакции по `amount_bucket`.

`stg_transactions.yml`:

* Описания колонок.
* Тесты:
    * `not_null` на `transaction_time`, `us_state`, `amount`, `target`;
    * `accepted_values` на `target` и `amount_bucket` (`small`, `medium`, `large`);

---

## Витрины (marts)

Все модели строятся от `ref('stg_transactions')`.

**1. `mart_daily_state_metrics`**

* Группировка: `transaction_date`, `us_state`.
* Метрики: `total_transactions`, `total_amount`, `avg_amount`, `p95_amount`, `large_tx_share`.
* Тесты: `dbt_utils.unique_combination_of_columns(transaction_date, us_state)`, `not_null` на ключах и метриках.

**2. `mart_fraud_by_category`**

* Группировка: `cat_id`.
* Метрики: `total_transactions`, `fraud_transactions`, `fraud_rate`, `total_amount`, `fraud_amount`.
* Тесты: уникальность по `cat_id`, `not_null`, singular-тест, что `fraud_rate` в `[0, 100]`.

**3. `mart_fraud_by_state`**

* Группировка: `us_state`.
* Метрики: `total_transactions`, `fraud_transactions`, `fraud_rate`, `total_amount`, `fraud_amount`, счётчики клиентов и
  мерчантов.
* Тесты: уникальность по `us_state`, `not_null` на ключах и агрегатах.

**4. `mart_customer_risk_profile`**

* Группировка: `customer_id` (комбинация `name_1`, `name_2`, `gender`, `us_state`).
* Метрики: `total_transactions`, `fraud_transactions`, `fraud_rate`, `avg_amount`, `p95_amount`, `risk_level` ∈ {`HIGH`,
  `MEDIUM`, `LOW`}.
* Тесты: уникальность по `customer_id`, `accepted_values` для `risk_level`.

**5. `mart_hourly_fraud_pattern`**

* Группировка: `day_of_week`, `transaction_hour`.
* Метрики: `total_transactions`, `fraud_transactions`, `fraud_rate`, `total_amount`.
* Тесты: уникальность по `(day_of_week, transaction_hour)`, `not_null`.

**6. `mart_merchant_analytics`**

* Группировка: `merch`.
* Метрики: `total_transactions`, `fraud_transactions`, `fraud_rate`, `total_amount`, `fraud_amount`, `p95_amount`,
  `suspicious_flag` (0/1).
* Тесты: уникальность по `merch`, `accepted_values` для `suspicious_flag`.

---

## Макросы и seeds

**`macros/amount_bucket.sql`**

* Маппинг суммы в категорию:

  ```text
  amount < 50      → 'small'
  50 ≤ amount ≤ 200 → 'medium'
  amount > 200     → 'large'
  ```

* Используется в `stg_transactions` и витринах.

**`seeds/states.csv`**

* Справочник по штатам: `us_state` + регион / `is_high_risk_region`.
* Используется в `mart_fraud_by_state` для обогащения.

---

## Тесты

**Schema/data tests**

* В `sources.yml`, `stg_transactions.yml`, `marts/schema.yml`:

    * `not_null` на важные поля и метрики;
    * `unique` / `dbt_utils.unique_combination_of_columns` для:

        * `(transaction_date, us_state)`,
        * `cat_id`, `us_state`, `merch`,
        * `(day_of_week, transaction_hour)`,
        * `customer_id`;
    * `accepted_values` для:

        * `gender` (`M`, `F`),
        * `target` (`0`, `1`),
        * `amount_bucket` (`small`, `medium`, `large`),
        * `risk_level` (`HIGH`, `MEDIUM`, `LOW`),
        * `suspicious_flag` (`0`, `1`).
* Часть проверок сделана через `dbt_expectations`.

**Singular tests**

* `tests/assert_no_negative_amounts.sql` — проверка, что в `stg_transactions` нет `amount < 0`.
* `tests/assert_fraud_rate_bounds.sql` — проверка, что в `mart_fraud_by_category` `fraud_rate` не выходит за `[0, 100]`.

**Unit tests**

Изначально пробовали завести нативные `unit_tests` dbt 1.8 для ClickHouse
(`stg_transactions` и `mart_fraud_by_category`), но они стабильно падали из-за
ограничений адаптера (`ENGINE = Memory` + `ORDER BY/PARTITION BY` в
временных таблицах).

В итоге нативные `unit_tests` для ClickHouse отключили и сделали два
эквивалентных singular-теста:

- `test_stg_transactions_amount_bucket` — проверяет разбиение `amount` на `small/medium/large`;
- `test_mart_fraud_by_category_basic` — проверяет формулы `total_transactions`, `fraud_transactions`,
  `total_amount`, `fraud_amount` и `fraud_rate` для выбранной категории.

Эти тесты запускаются через обычный `dbt test` и фактически выполняют роль юнит-тестов бизнес-логики.


---

## Линтинг и pre-commit

**`.sqlfluff`**

* Диалект `clickhouse`.
* Базовые правила форматирования SQL.

**`.pre-commit-config.yaml`**

* Хуки:
    * `sqlfluff-lint --dialect clickhouse`
    * `sqlfluff-fix --dialect clickhouse`
