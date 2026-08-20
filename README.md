# Olist E-Commerce Data Warehouse

## Project Overview
An end-to-end data warehouse project using real Brazilian e-commerce data from Olist (100k+ orders).

## Tech Stack
- **Python** + Pandas — data ingestion
- **Supabase** (PostgreSQL) — cloud data warehouse
- **dbt** — data transformation and modeling
- **Power BI** — business intelligence dashboard

## Architecture
Raw CSVs → Staging Views → Star Schema → BI Dashboard

## Star Schema
- `fact_orders` — core fact table (orders, payments, reviews)
- `dim_customers` — customer dimension
- `dim_products` — product dimension
- `dim_sellers` — seller dimension
- `dim_date` — date dimension

## Key Business Insights
1. São Paulo sellers generate the highest revenue (244k+)
2. SP customers receive orders fastest (8.7 days avg)
3. Revenue grew 10x from late 2016 to mid 2017
4. Higher review scores strongly correlate with earlier delivery
5. Beauty & health is the top category at 1.3M revenue

## How to Run
1. Clone the repo
2. Install dependencies: `pip install pandas sqlalchemy psycopg2-binary dbt-postgres python-dotenv`
3. Set up `.env` with your database credentials
4. Run `python load_data.py` to load raw data
5. Run `dbt run` inside `olist_dbt/` to build models
## Dashboard Screenshots

### Overview Page
![Overview](screenshots/Screenshot%202026-08-20%20135129.png)

### DAX Measures Page
![DAX Measures](screenshots/Screenshot%202026-08-20%20135111.png)

### Seller Detail (Drill-through)
![Seller Detail](screenshots/Screenshot%202026-08-20%20135145.png)