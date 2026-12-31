# Retail Analytics Engineering with dbt and Databricks

## Project Overview

An end-to-end retail analytics engineering project built
using dbt, Databricks SQL, Delta Lake and Unity Catalog.

The project transforms validated Instacart Silver-layer
data into business-ready analytical models.

## Technologies

- Databricks
- dbt Cloud
- SQL and Jinja
- Delta Lake
- Unity Catalog
- Git
- YAML

## Data Scale

- 33,819,106 observed order items
- 3,346,083 orders with observed basket contents
- 206,209 customers
- 49,688 products
- Average basket size: 10.11 items

## Engineering Implementation

- Source definitions and staging views
- Intermediate order basket transformations
- Customer intelligence and product performance marts
- Incremental MERGE with historical batch replay
- Duplicate-free incremental replay validation
- SCD Type 2 snapshots using simulated product changes
- Reusable Jinja macros
- Automated reconciliation and data quality testing
- Model documentation and data lineage
- Git-based version control

## Build Validation

- 7 SQL models
- 30 automated data quality tests
- 1 CSV seed
- 1 snapshot
- 39 successful resource executions
- 0 warnings
- 0 errors
- Observed build runtime: 29.6 seconds

## Build Command

dbt build --vars '{"replay_start": 2, "replay_end": 3}'

## Business Applications

- Customer behavioral segmentation
- Product purchase frequency analysis
- Reorder behavior analysis
- Shopping basket analysis
- Historical product attribute tracking

## Demonstration Notes

Incremental processing uses historical order-number
batches rather than live ingestion.

Snapshot history uses three synthetic products.
The original Instacart data does not contain prices.

To reproduce snapshot history in a fresh environment,
first seed Organic Milk at 3.99 and Whole Wheat Bread
with active status. Run the snapshot, then update milk
to 4.49 and bread to inactive. Reload the seed and
run the snapshot again.

The original dataset includes test orders without
observed basket contents. These are excluded from
basket-level analytics.

## Author

Rohith Gaddam
MS in Information Systems
Central Michigan University