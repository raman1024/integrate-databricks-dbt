# integrate-databricks-dbt

A hands-on learning project for **dbt on Databricks**. It takes raw retail CSVs (customers, orders, order items, products, employees, stores), loads them into Databricks, and transforms them with dbt into a bronze → silver → gold (medallion) pipeline that ends in a star schema.

The goal is to practise the core dbt concepts: **sources, lineage, models, tests and snapshots**.

## Pipeline

```
flowchart LR
    CSV["CSV files<br/>initial-load/"] -->|upload| VOL["Volume<br/>practice.bronze.files"]
    VOL -->|COPY INTO| BRONZE["bronze<br/>raw tables"]
    BRONZE -->|"source() · incremental"| SILVERT["silver_t<br/>cleaned tables"]
    SILVERT -->|"Jinja-generated joins"| SILVERB["silver_b<br/>obt_b (One Big Table)"]
    SILVERB -->|"ephemeral + snapshot"| DIMS["gold<br/>dim_* (SCD Type 2)"]
    SILVERB -->|"ref()"| FACT["gold<br/>fact_orders"]
```

| **Layer** | **Schema** | **What it holds** | **Built by** |
| --- | --- | --- | --- |
| Bronze | `practice.bronze` | Raw copy of the CSVs | `COPY INTO` (SQL) |
| Silver (transformed) | `practice.silver_t` | One cleaned, incremental table per source | dbt models |
| Silver (business) | `practice.silver_b` | `obt_b`: every table joined into one wide table | dbt model |
| Gold | `practice.gold` | `fact_orders` + `dim_customers`, `dim_products`, `dim_stores`, `dim_employees`, `dim_orders` | dbt models + snapshots |

## dbt concepts covered

| **Concept** | **Where** |
| --- | --- |
| Sources | `models/source/sources.yml`, used via `source('walmart_databricks', ...)` |
| Lineage | `source()` / `ref()` calls; view with `dbt docs generate && dbt docs serve` |
| Models \& materializations | `table`, `incremental` (silver\_t), `ephemeral` (gold/ephemeral), set in `dbt_project.yml` and `config()` |
| Tests | Built-in `not_null` / `unique` in `models/silver_t/properties.yml`, custom generic test `positive_value` in `tests/generic/` |
| Snapshots | `snapshots/dim_*.yml`: timestamp strategy, SCD Type 2 history |
| Jinja \& macros | Loop-generated joins in `obt_b.sql`; `generate_schema_name` override in `macros/custom_schema.sql` |

## Project structure

```
integrate-databricks-dbt/
├── initial-load/            # Source CSV files
├── setup/
│   └── 00-create-volume-tables.sql   # Catalog, volume and empty bronze tables
├── ingestion/
│   └── 01-load-bronze.sql            # COPY INTO bronze tables
├── walmart_project/         # dbt project
│   ├── dbt_project.yml
│   ├── macros/
│   ├── models/
│   │   ├── source/          # sources.yml
│   │   ├── silver_t/        # incremental cleaned models + tests
│   │   ├── silver_b/        # obt_b (One Big Table)
│   │   └── gold/
│   │       ├── ephemeral/   # eph_* inputs for snapshots
│   │       └── fact/        # fact_orders
│   ├── snapshots/           # dim_* (SCD Type 2)
│   └── tests/generic/       # custom generic tests
├── pyproject.toml           # Python deps (managed with uv)
└── uv.lock
```

## Prerequisites

A Databricks workspace with Unity Catalog and a SQL warehouse

Python 3.14 and [uv](https://docs.astral.sh/uv/)

A Databricks personal access token

## Getting started

**1. Install dependencies**

```
uv sync
```

This installs `dbt-core` and the `dbt-databricks` adapter into a local virtual environment.

**2. Set up Databricks**

Run `setup/00-create-volume-tables.sql` in a Databricks SQL editor. It creates the `practice` catalog, the `practice.bronze.files` volume and empty bronze tables.

**3. Upload the data**

Upload each CSV from `initial-load/` into its own folder in the volume, for example:

```
/Volumes/practice/bronze/files/customers/customers.csv
/Volumes/practice/bronze/files/orders/orders.csv
```

**4. Load bronze**

Run `ingestion/01-load-bronze.sql`. `COPY INTO` infers the schema from the CSV headers and only loads files it hasn't loaded before.

**5. Configure the dbt connection**

Create `walmart_project/profiles.yml` (it is git-ignored, so it is not in the repo):

```
walmart_project:
  target: dev
  outputs:
    dev:
      type: databricks
      host: <your-workspace>.cloud.databricks.com
      http_path: /sql/1.0/warehouses/<warehouse-id>
      token: <your-personal-access-token>
      catalog: practice
      schema: bronze
      threads: 4
```

Check the connection:

```
cd walmart_project
uv run dbt debug
```

**6. Build everything**

```
uv run dbt build
```

`dbt build` runs models, snapshots and tests in dependency order. To run one part at a time:

```
uv run dbt run        # models
uv run dbt test       # tests
uv run dbt snapshot   # snapshots (dimensions)
```

**7. Explore the lineage graph**

```
uv run dbt docs generate
uv run dbt docs serve
```

## Known issues

This is a practice project, and a few things are left as learning exercises:

`obt_b` joins employees on `store_id`, which repeats each order line once per employee in the store.

`obt_b` references silver tables by full name instead of `ref()`, so dbt can't see that dependency in the lineage graph.

The incremental silver models put `WHERE` outside the `is_incremental()` block, so a first run or `--full-refresh` fails.

`eph_orders` includes `order_item_id`, so `order_id` is not unique for the `dim_orders` snapshot.

## Tech stack

Databricks (Unity Catalog, Delta Lake, SQL warehouse) · dbt-core · dbt-databricks · uv
