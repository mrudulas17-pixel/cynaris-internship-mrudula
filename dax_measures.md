# DAX Measures and Calculated Columns in Power BI

## Learning Objective

Write DAX (Data Analysis Expressions) to create calculated columns and measures for dynamic business reporting.

## Dataset Used

**Dataset:** `Sales_Data`

**Columns:**
- `Order_ID`
- `Order_Date`
- `Product`
- `Category`
- `Quantity`
- `Sales`
- `Cost`

---

## Task 1: Using CALCULATE() to Apply Filters

**Objective:** Apply filters to measures and calculate sales for a specific category.

### DAX Expressions

```dax
Total Sales =
SUM(Sales_Data[Sales])
```

```dax
Electronics Sales =
CALCULATE(
    [Total Sales],
    Sales_Data[Category] = "Electronics"
)
```

### Explanation

- `SUM()` calculates the total sales amount.
- `CALCULATE()` evaluates an expression in a modified filter context.
- The category condition filters the calculation to include only Electronics sales.

**Expected result:** ₹3,45,000.

---

## Task 2: Calculating Year-to-Date (YTD) Sales Using DATESYTD()

**Objective:** Calculate cumulative sales from the beginning of the year up to the selected date.

### Calendar Table

```dax
Calendar =
CALENDAR(
    DATE(2025, 1, 1),
    DATE(2025, 12, 31)
)
```

Create a relationship from `Calendar[Date]` to `Sales_Data[Order_Date]`, and mark `Calendar` as the date table.

### DAX Measure

```dax
YTD Sales =
CALCULATE(
    [Total Sales],
    DATESYTD(Calendar[Date])
)
```

### Explanation

- `DATESYTD()` returns the dates from the beginning of the year through the current date in the filter context.
- `CALCULATE()` evaluates `[Total Sales]` over that date range.
- This measure can be used in a visual with Calendar month or date fields to analyse year-to-date sales.

**Expected monthly results for the sample dataset:**

| Month | YTD Sales |
|---|---:|
| January | ₹1,05,000 |
| February | ₹1,61,000 |
| March | ₹2,01,000 |
| April | ₹3,59,000 |
| May | ₹3,82,000 |

---

## Task 3: Creating a Running Total Using EARLIER()

**Objective:** Calculate cumulative sales for each transaction using a calculated column.

### DAX Calculated Column

```dax
Running Total =
CALCULATE(
    SUM(Sales_Data[Sales]),
    FILTER(
        Sales_Data,
        Sales_Data[Order_Date]
            <= EARLIER(Sales_Data[Order_Date])
    )
)
```

### Explanation

- `EARLIER()` retrieves the current row's date from an outer row context.
- `FILTER()` returns rows with dates less than or equal to the current row's date.
- `CALCULATE()` evaluates the sales sum over the filtered rows.
- The calculated column displays cumulative sales based on the transaction date.

**Note:** Transactions with the same date receive the same cumulative total. A unique transaction sequence or tie-breaker is needed for a strictly sequential running total.

---

## Task 4: Creating a Calculated Column for Profit Margin %

**Objective:** Calculate the profit margin percentage for each sales transaction.

### DAX Calculated Column

```dax
Profit Margin % =
DIVIDE(
    Sales_Data[Sales] - Sales_Data[Cost],
    Sales_Data[Sales],
    0
) * 100
```

### Explanation

- Profit is calculated by subtracting cost from sales.
- Profit margin is calculated by dividing profit by sales and multiplying by 100.
- `DIVIDE()` safely handles division-by-zero situations.
- The calculated column stores a profit margin percentage for each transaction.

**Example:**

- Sales = ₹1,00,000
- Cost = ₹80,000
- Profit = ₹20,000
- Profit Margin = 20%

---

## Task 5: Understanding Context Transition

**Objective:** Understand row context, filter context, and how context transition works in DAX.

### 1. Row Context

Row context evaluates an expression for each individual row. It is commonly used in calculated columns.

Example:

```dax
Profit =
Sales_Data[Sales] - Sales_Data[Cost]
```

This calculated column determines the profit for every transaction separately.

### 2. Filter Context

Filter context determines which records are included in a calculation. It can come from slicers, report filters, visualizations, relationships, or DAX expressions.

Example:

```dax
Total Electronics Sales =
CALCULATE(
    SUM(Sales_Data[Sales]),
    Sales_Data[Category] = "Electronics"
)
```

This measure calculates sales only for the Electronics category.

### 3. Context Transition

Context transition occurs when `CALCULATE()` converts an existing row context into filter context.

Example:

```dax
Sales with Context Transition =
CALCULATE(
    SUM(Sales_Data[Sales])
)
```

When this expression is used in a calculated column, `CALCULATE()` converts the current row context into filter context before evaluating the expression.

### Key Differences

| Context | Description |
|---|---|
| Row Context | Evaluates calculations row by row. |
| Filter Context | Determines which rows are included in a calculation. |
| Context Transition | Converts row context into filter context using `CALCULATE()`. |

---

## Key Learnings

- Created DAX measures using `SUM()` and `CALCULATE()`.
- Applied filters to calculate category-specific sales.
- Created a YTD sales measure using `DATESYTD()`.
- Built a cumulative running total using `EARLIER()` and `FILTER()`.
- Created a calculated column to analyse profit margin percentages.
- Understood row context, filter context, and context transition.
- Practised using DAX calculations for business reporting.

## Conclusion

Successfully practised DAX expressions in Power BI by creating measures and calculated columns. Applied filtering, time intelligence, cumulative calculations, and profitability analysis to understand how DAX supports dynamic business reporting.
