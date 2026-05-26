# olist_analysis_pipeline — E-Commerce Analysis Pipeline

An AI-enabled analysis pipeline built on the Olist Brazilian e-commerce dataset,
with dbt for data transformation and a notebook-based analyst workflow augmented by Claude.

## Stack

- Python 3.12, managed with `uv`
- Postgres 16 + pgvector (local via Docker)
- dbt-postgres for transformations
- Anthropic Claude API for AI-assisted analysis
- DuckDB for notebook queries
- FastAPI for serving

## Repo layout

dbt/          — all dbt models, tests, and seeds
pipeline/     — data loading scripts
api/          — FastAPI application
notebooks/    — exploratory analysis and AI-assisted EDA
init/         — Postgres init SQL (runs on first docker compose up)
scripts/      — one-off utility scripts

## Essential commands

### Environment
Start database:       docker compose up -d
Stop database:        docker compose down
Reset database:       docker compose down -v && docker compose up -d
Open psql:            docker exec -it olist_db psql -U olist -d olist
Install deps:         uv sync --all-groups
Activate venv:        source .venv/bin/activate

### dbt
Run all models:       cd dbt/olist_analysis && uv run dbt run
Build + test:         cd dbt/olist_analysis && uv run dbt build
Test only:            cd dbt/olist_analysis && uv run dbt test
Run one model:        cd dbt/olist_analysis && uv run dbt run --select MODEL_NAME
Compile (no execute): cd dbt/olist_analysis && uv run dbt compile
Generate docs:        cd dbt/olist_analysis && uv run dbt docs generate && uv run dbt docs serve

### API
Start API:            cd api && uvicorn main:app --reload --port 8000
Run tests:            uv run pytest

### Pipeline
Load Olist data:      uv run python pipeline/loaders/load_olist.py
Start notebook:       uv run jupyter notebook notebooks/ai_explore.ipynb

## dbt model conventions

- Staging models: prefix stg_, one model per source table
- Intermediate models: prefix int_, joins and feature logic
- Mart models: prefix fct_ or dim_, final wide tables for downstream use
- All models must have a schema.yml entry with at minimum a description and
  not_null + unique tests on the primary key

## Code conventions

- Python: ruff for linting and formatting (line length 88)
- SQL: sqlfluff with postgres dialect
- All Python files use type hints
- Tests live in tests/ and mirror the source directory structure
- Never commit .env files, raw data files, or dbt target/ directory

## Environment variables

Copy .env.example to .env and fill in values before running anything.
Required: DATABASE_URL, POSTGRES_HOST, POSTGRES_PORT, POSTGRES_DB,
          POSTGRES_USER, POSTGRES_PASSWORD, ANTHROPIC_API_KEY
