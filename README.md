# Week 2 – Pandas and SQL for Data Analysis

This repository contains only the files needed to complete the Week 2 assignments.

## Files
- `sales_data.csv` — supplied 200-row sales dataset, converted to CSV for Pandas and SQL.
- `pandas_week2_answers.py` — solutions for all five Python/Pandas questions in the Practice Questions PDF.
- `week2_sql_assignment.sql` — MySQL queries for the SQL topics and assignment in the Week 2 PDF.

## Part A: Python / Pandas
1. Install Python if it is not already installed.
2. Open Command Prompt or the VS Code terminal in this folder.
3. Install the required packages:
   `python -m pip install pandas openpyxl`
4. Run:
   `python pandas_week2_answers.py`

The script prints the requested information and creates these result files when run:
`cleaned_sales_data.csv`, `category_revenue.csv`, `sorted_sales_data.csv`, and `correlation_matrix.csv`.

## Part B: SQL (MySQL Workbench)
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `week2_sql_assignment.sql` and execute the setup section to create the database and `sales_data` table.
3. In the SCHEMAS panel, expand `week2_data_analysis` and right-click `sales_data`.
4. Choose **Table Data Import Wizard**, select `sales_data.csv` from this folder, and complete the import. Map the CSV columns to the matching table columns.
5. Reopen the SQL file and execute the remaining queries (or select and run them individually).

The SQL file covers SELECT, WHERE, GROUP BY, ORDER BY, SUM, AVG, COUNT, JOIN, subquery, CASE, top customers, and average order values.

## Dataset note
The supplied workbook contains 200 rows and these columns:
`order_id`, `customer_name`, `order_date`, `category`, `sub_category`, `product_name`, `quantity`, `unit_price`, `total_price`, `region`.
The supplied dataset has no missing values or duplicate rows; the Pandas cleaning code still handles them if they occur in another copy of the data.
