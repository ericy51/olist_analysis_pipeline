# recsys — Recommendation System

A personal project to build a recommendation system backed by a vector store,
with dbt for data transformation and FastAPI for serving.

## Stack

- Python 3.12, managed with `uv`
- Postgres 16 + pgvector (local via Docker)
- dbt-postgres for transformations
- sentence-transformers for embeddings
- FastAPI for the recommendation API

## Repo layout

dbt/          — all dbt models, tests, and seeds
pipeline/     — embedding generation and data loading scripts
api/          — FastAPI application
notebooks/    — exploratory analysis
init/         — Postgres init SQL (runs on first docker compose up)
scripts/      — one-off utility scripts

## Essential commands

### Environment
Start database:       docker compose up -d
Stop database:        docker compose down
Reset database:       docker compose down -v && docker compose up -d
Open psql:            docker exec -it recsys_db psql -U recsys -d recsys
Install deps:         uv sync --all-groups
Activate venv:        source .venv/bin/activate

### dbt
Run all models:       cd dbt && dbt run
Build + test:         cd dbt && dbt build
Test only:            cd dbt && dbt test
Run one model:        cd dbt && dbt run --select MODEL_NAME
Compile (no execute): cd dbt && dbt compile
Generate docs:        cd dbt && dbt docs generate && dbt docs serve

### API
Start API:            cd api && uvicorn main:app --reload --port 8000
Run tests:            uv run pytest

### Pipeline
Load therapist data:  uv run python pipeline/loaders/load_therapists.py
Generate embeddings:  uv run python pipeline/embeddings/generate.py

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
          POSTGRES_USER, POSTGRES_PASSWORD
