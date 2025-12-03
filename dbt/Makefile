DBT_VENV = .venv_dbt
DBT      = $(DBT_VENV)/bin/dbt
PIP      = $(DBT_VENV)/bin/pip

export DBT_PROFILES_DIR := $(shell pwd)

.PHONY: deps seed run test docs all

venv:
	@echo "Создание и настройка виртуального окружения..."
	python3 -m venv $(DBT_VENV)
	$(PIP) install -r requirements_dbt.txt

deps:
	$(DBT) deps

seed:
	$(DBT) seed

run:
	$(DBT) run

test:
	$(DBT) test

docs:
	$(DBT) docs generate
	$(DBT) docs serve

all: venv deps seed run test
