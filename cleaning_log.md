# Data Cleaning Quality Log

## Dataset overview
- Original rows: 505
- Original columns: 12
- Final rows: 500
- Final columns: 12

## Before cleaning
- Missing cells: 115
- Duplicate rows: 5

## Cleaning decisions
1. **Duplicates:** Removed exact duplicate rows using `drop_duplicates()`, keeping the first occurrence.
2. **Missing values:**
   - Customer_Age: mean imputation.
   - Unit_Price and Customer_Rating: median imputation.
   - Product_Category, Sales_Channel, and Order_Status: mode imputation.
   - Region and Payment_Method: forward-fill after sorting by Order_Date; remaining missing values filled with mode.
   - Discount_Pct: median imputation.
3. **Outliers:** Detected with the IQR rule (1.5 × IQR) in Customer_Age, Quantity, Unit_Price, Discount_Pct, and Customer_Rating. Capped values at the calculated IQR lower and upper bounds.
4. **Text standardisation:** Trimmed whitespace, standardised casing, and mapped known spelling variations to consistent category values.
5. **Validation:** Checked missing values, duplicate rows, final dimensions, and numerical summaries.

## After cleaning
- Missing cells: 0
- Duplicate rows: 0

## Notes
IQR-based outlier flags are statistical indicators, not automatic proof of incorrect data. In a production workflow, validate unusual values with business context before capping or removing them.
