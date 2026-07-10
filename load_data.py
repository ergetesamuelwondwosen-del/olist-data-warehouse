import pandas as pd
from sqlalchemy import create_engine
from urllib.parse import quote_plus
from dotenv import load_dotenv
import os

load_dotenv()

password = os.getenv("SUPABASE_PASSWORD")
encoded_password = quote_plus(password)

CONNECTION_STRING = f"postgresql://postgres.ilmbpirtxdexhixzvfrz:{encoded_password}@aws-1-eu-west-2.pooler.supabase.com:6543/postgres"

engine = create_engine(CONNECTION_STRING)

csv_folder = "data/raw"
file_table_map = {
    "olist_orders_dataset.csv": "raw_orders",
    "olist_customers_dataset.csv": "raw_customers",
    "olist_order_items_dataset.csv": "raw_order_items",
    "olist_products_dataset.csv": "raw_products",
    "olist_order_payments_dataset.csv": "raw_payments",
    "olist_order_reviews_dataset.csv": "raw_reviews",
    "olist_sellers_dataset.csv": "raw_sellers",
}

for filename, table_name in file_table_map.items():
    filepath = os.path.join(csv_folder, filename)
    if os.path.exists(filepath):
        print(f"Loading {filename} -> {table_name}...")
        df = pd.read_csv(filepath)
        df.to_sql(table_name, engine, if_exists="replace", index=False)
        print(f"  Done: {len(df)} rows loaded.")
    else:
        print(f"  WARNING: {filepath} not found, skipping.")

print("All done!")