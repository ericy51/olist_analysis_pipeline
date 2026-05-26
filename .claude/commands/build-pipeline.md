Run the full data pipeline from raw data to marts:

1. Run `docker compose up -d` and wait for healthy status
2. Run `uv run python pipeline/loaders/load_olist.py` to load raw CSV data
3. Run `cd dbt/olist_analysis && uv run dbt build` to run all models and tests
4. Report any errors and suggest fixes
