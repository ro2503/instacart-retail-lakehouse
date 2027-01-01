# Instacart Retail Intelligence Dashboard

[View the published Tableau Public dashboard](https://public.tableau.com/views/InstacartRetailIntelligenceDashboard/InstacartRetailIntelligence)

## Workbook

- `Instacart Retail Intelligence Dashboard_v2026.2.twbx`: original Tableau packaged workbook with embedded extracts.
- Seven worksheets: Executive KPIs, Customer Segmentation, Top 10 Products, Department Performance, Order Demand Heatmap, Market Basket Analysis, Data Quality Status.
- One dashboard: Instacart Retail Intelligence.

## Data flow

Databricks Gold tables (retail_dev.gold) -> SQL exports (CSV) -> Tableau extracts -> published Tableau dashboard.

The published dashboard uses a snapshot of the exported data, not a live Databricks connection. To refresh, re-export the source data and update the workbook's data sources before republishing.

## Key indicators

| Metric | Value |
|---|---:|
| Observed orders | 3,346,083 |
| Observed customers | 206,209 |
| Product lines | 33,819,106 |
| Reorder rate | 59.01% |
| Average basket size | 10.11 |
| Rejected records reported by the data quality table | 0 |

## Notes

The original workbook is preserved unchanged. Its embedded data extracts support viewing the workbook; the original standalone CSV exports and a separate dashboard screenshot are not included. The workbook structure has been checked, but the live published dashboard has not been independently verified.
