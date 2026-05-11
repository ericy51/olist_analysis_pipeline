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

    df.to_sql(
        name=table_name,
        schema="raw",
        con=engine,
        if_exists="replace",  # replace on reload — safe for raw layer
        index=False,
        method="multi",
        chunksize=500,
    )
    print(f"Loaded {len(df)} rows into raw.{table_name}")


if __name__ == "__main__":
    load_csv("data/dim_providers.csv", "therapists")
