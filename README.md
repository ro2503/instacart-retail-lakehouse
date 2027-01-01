# Instacart Retail Lakehouse & AI Intelligence

End-to-end retail data engineering, analytics, machine learning and generative AI project built using the Instacart Market Basket dataset.

## Architecture

```mermaid
flowchart TD
    A[Instacart Dataset] --> B[Bronze Layer]
    B --> C[Silver Layer]
    C --> D[Gold Layer]
    C --> E[dbt Analytics]
    D --> F[Tableau Dashboard]
    D --> G[ML Feature Engineering]
    G --> H[XGBoost Predictions]
    H --> I[MLflow Tracking]
    H --> J[Delta Prediction Tables]
    D --> K[RAG Knowledge Base]
    J --> K
    I --> K
    K --> L[CSV Snapshot]
    L --> M[Embeddings and ChromaDB]
    M --> N[Evidence Retrieval]
    N --> O[Qwen LLM]
    O --> P[Output Validation]
    P --> Q[Retail Intelligence Report]
    R[Lakeflow Jobs] -. Orchestration .-> B
    S[GitHub Actions] -. Notebook Deployment .-> T[CD Validation Job]
```

## Technology Stack

| Layer | Technologies |
|---|---|
| Data Processing | Databricks, PySpark, Python, SQL |
| Data Storage | Delta Lake |
| Governance | Unity Catalog |
| Data Modeling | Dimensional Modeling, dbt |
| Orchestration | Lakeflow Jobs |
| CI/CD | GitHub Actions |
| Visualization | Tableau |
| Machine Learning | XGBoost, scikit-learn |
| MLOps | MLflow |
| Generative AI | Qwen, Hugging Face Transformers |
| RAG | Sentence Transformers, ChromaDB |
| Development | Databricks, Google Colab, GitHub |

## Dataset

| Metric | Value |
|---|---:|
| Observed Orders | 3,346,083 |
| Customers | 206,209 |
| Order-Product Records | 33,819,106 |
| Historical Reorder Rate | 59.01% |
| Average Basket Size | 10.11 |

## Implementation

### Data Engineering

- Bronze, Silver and Gold medallion architecture.
- PySpark ingestion, transformation and validation.
- Delta Lake and Unity Catalog.
- Fact and dimension tables.
- Data quality and reconciliation checks.
- Broadcast joins, partitioning, caching, skew mitigation
  and performance benchmarking.
- Delta optimization and time travel.

### Analytics Engineering and Orchestration

- Six dbt models and 27 successful dbt tests.
- Lakeflow Jobs for batch pipeline orchestration.
- GitHub Actions for source validation and automated notebook
  deployment.
- Separate deployment validation job.

### Business Intelligence

Seven Tableau worksheets covering executive KPIs, customer
segmentation, product performance, department performance,
order demand, market basket analysis and data quality.

[View Tableau Dashboard](https://public.tableau.com/views/InstacartRetailIntelligenceDashboard/InstacartRetailIntelligence)

### Machine Learning and MLOps

Customer reorder prediction using historical purchasing
patterns and 12 engineered features.

| Metric | Result |
|---|---:|
| Customers Sampled | 20,579 |
| ML Prediction Candidates | 1,329,302 |
| Holdout ROC-AUC | 0.8212 |
| Baseline Average Precision | 0.3167 |
| XGBoost Average Precision | 0.3961 |
| Relative AP Improvement | 25.1% |
| Batch Prediction Records | 482,973 |

MLflow tracks model parameters, evaluation metrics,
model artifacts and scoring configuration.

### Generative AI and RAG

- 73 knowledge documents derived from retail analytics,
  ML predictions and model evaluation.
- 384-dimensional sentence embeddings.
- ChromaDB vector storage and metadata-filtered retrieval.
- Qwen2.5-1.5B-Instruct language model.
- Structured JSON generation and output validation.
- Evidence-grounded retail management recommendations.
- Five successful report quality checks.

## Repository Structure

```text
instacart-retail-lakehouse/
├── .github/workflows/
├── 01_Databricks/
├── 02_dbt/
├── 03_Orchestration/
├── 05_Tableau/
├── 06_AI_Retail_Intelligence/
├── .gitignore
└── README.md
```

## Project Scope and Limitations

This is a production-style portfolio implementation, not
a commercial production deployment.

The ML experiment uses approximately 10% of customers to
limit compute consumption. Predictions represent potential
repeat purchases, not confirmed future outcomes.

Tableau and the RAG application use exported data snapshots.
The AI report is generated through a manually executed
workflow. Business recommendations require human review.

## Author

Rohith Gaddam
