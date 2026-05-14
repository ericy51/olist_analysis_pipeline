import os

import pandas as pd
import sqlalchemy as sa
from dotenv import load_dotenv

load_dotenv()

engine = sa.create_engine(os.getenv("DATABASE_URL"))


def load_csv(filepath: str, table_name: str) -> None:
    df = pd.read_csv(filepath)

    # Add audit column
    df["loaded_at"] = pd.Timestamp.now()

    with engine.begin() as conn:
        exists = conn.execute(
            sa.text(
                "SELECT 1 FROM information_schema.tables "
                "WHERE table_schema = 'raw' AND table_name = :t"
            ),
            {"t": table_name},
        ).fetchone()
        if exists:
            conn.execute(sa.text(f"TRUNCATE TABLE raw.{table_name}"))

    df.to_sql(
        name=table_name,
        schema="raw",
        con=engine,
        if_exists="append",
        index=False,
        method="multi",
        chunksize=500,
    )
    print(f"Loaded {len(df)} rows into raw.{table_name}")


if __name__ == "__main__":
    load_csv("data/dim_providers.csv", "therapists")
    load_csv("data/dim_clients.csv", "clients")
    load_csv("data/ta.csv", "ta_scores")
    load_csv("data/gad7.csv", "gad7_scores")
