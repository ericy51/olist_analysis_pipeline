Run the full data pipeline from raw data to embeddings:

1. Run `docker compose up -d` and wait for healthy status
2. Run `cd dbt && dbt build` to run all models and tests
3. Run `uv run python pipeline/embeddings/generate.py` to generate embeddings
4. Report any errors and suggest fixes
