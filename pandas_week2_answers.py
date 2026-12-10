"""
Week 2 - Python for Data Analysis
Tasks from the supplied practice-set PDF:
1. Load CSV and display basic information.
2. Handle missing values and duplicates.
3. Group by category and calculate total revenue.
4. Sort by multiple columns.
5. Create a correlation matrix for numerical columns.

Run from this folder:
    python pandas_week2_answers.py
"""

import pandas as pd

# 1. Load CSV and display basic information
df = pd.read_csv("sales_data.csv")
print("FIRST 5 ROWS")
print(df.head())
print("\nDATASET INFORMATION")
df.info()
print("\nDESCRIPTIVE STATISTICS")
print(df.describe(include="all"))

# 2. Handle missing values and duplicates
cleaned = df.copy()

# Fill missing numeric values with the column median.
numeric_columns = cleaned.select_dtypes(include="number").columns
for column in numeric_columns:
    cleaned[column] = cleaned[column].fillna(cleaned[column].median())

# Fill missing text values with the most frequent value.
text_columns = cleaned.select_dtypes(include=["object"]).columns
for column in text_columns:
    if cleaned[column].isna().any():
        mode_values = cleaned[column].mode()
        if not mode_values.empty:
            cleaned[column] = cleaned[column].fillna(mode_values.iloc[0])

# Remove duplicate rows.
cleaned = cleaned.drop_duplicates()
print("\nMissing values after cleaning:")
print(cleaned.isna().sum())
print("\nDuplicate rows after cleaning:", cleaned.duplicated().sum())
cleaned.to_csv("cleaned_sales_data.csv", index=False)

# 3. Group data by category and find total revenue
category_revenue = (
    cleaned.groupby("category", as_index=False)["total_price"]
    .sum()
    .rename(columns={"total_price": "total_revenue"})
    .sort_values("total_revenue", ascending=False)
)
print("\nTOTAL REVENUE BY CATEGORY")
print(category_revenue)
category_revenue.to_csv("category_revenue.csv", index=False)

# 4. Sort data by multiple columns
sorted_data = cleaned.sort_values(
    by=["category", "total_price"],
    ascending=[True, False]
)
print("\nDATA SORTED BY CATEGORY (A-Z) AND TOTAL PRICE (HIGH-LOW)")
print(sorted_data.head(10))
sorted_data.to_csv("sorted_sales_data.csv", index=False)

# 5. Create a correlation matrix for numerical columns
correlation_matrix = cleaned.select_dtypes(include="number").corr()
print("\nCORRELATION MATRIX")
print(correlation_matrix)
correlation_matrix.to_csv("correlation_matrix.csv")

print("\nCompleted. Result CSV files have been saved in this folder.")
