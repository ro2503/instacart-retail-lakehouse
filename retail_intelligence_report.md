# Instacart Retail Decision Intelligence Report

## Product Opportunities and AI Recommendations

### 1. Banana
- Department: produce
- Historical reorder rate: 84.51%
- Estimated repeat purchases: 735.66
- AI recommendation: Review current inventory availability and replenishment requirements.
- Evidence: [product_24852]

### 2. Bag of Organic Bananas
- Department: produce
- Historical reorder rate: 83.38%
- Estimated repeat purchases: 578.69
- AI recommendation: Conduct a controlled promotional experiment and measure its impact.
- Evidence: [product_13176]

### 3. Organic Baby Spinach
- Department: produce
- Historical reorder rate: 77.45%
- Estimated repeat purchases: 377.12
- AI recommendation: Monitor repeat purchase predictions before making further decisions.
- Evidence: [product_21903]

## Model Performance and Limitations

Model: XGBoost customer reorder prediction.
Holdout ROC-AUC: 0.8212
Holdout Average Precision: 0.3961
Baseline Average Precision: 0.3167
Precision: 0.3980
Recall: 0.4512
F1-score: 0.4229

Limitations:
The model uses approximately 10% of Instacart customers.
Predictions concern previously purchased products only.
Actual future purchase outcomes are unknown.
Predictions do not represent total retail demand.
Inventory availability, selling prices and revenue are unavailable.
Recommendations require business review.

Source: [model_performance]