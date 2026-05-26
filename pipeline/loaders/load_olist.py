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
    load_csv("data/olist_orders_dataset.csv", "orders")
    load_csv("data/olist_order_items_dataset.csv", "order_items")
    load_csv("data/olist_customers_dataset.csv", "customers")
    load_csv("data/olist_sellers_dataset.csv", "sellers")
    load_csv("data/olist_products_dataset.csv", "products")
    load_csv("data/olist_order_payments_dataset.csv", "order_payments")
    load_csv("data/olist_order_reviews_dataset.csv", "order_reviews")
    load_csv("data/olist_geolocation_dataset.csv", "geolocation")
    load_csv(
        "data/product_category_name_translation.csv",
        "product_category_name_translation",
    )
