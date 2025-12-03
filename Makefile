# Makefile в корне project_dbt

.PHONY: infra producer dbt all

infra:
	docker compose up -d clickhouse kafka zookeeper

producer:
	docker compose run --rm producer

dbt:
	cd dbt && make all

all: infra producer dbt
