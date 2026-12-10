/*
WEEK 2 - SQL FOR DATA ANALYSIS (MySQL 8.0)

Dataset: sales_data.csv (200 rows; columns are defined below).

Before running:
1. Create the table using this script.
2. Import sales_data.csv into the sales_data table using MySQL Workbench:
   Right-click the table > Table Data Import Wizard > select sales_data.csv.
3. After import finishes, run the remaining statements in this file.

The assignment asks for SELECT, WHERE, GROUP BY, ORDER BY, SUM, AVG, COUNT,
JOINs, subqueries, CASE statements, top customers, and average order values.
*/

CREATE DATABASE IF NOT EXISTS week2_data_analysis;
USE week2_data_analysis;

DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    order_date DATE,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(150),
    quantity INT,
    unit_price DECIMAL(12,2),
    total_price DECIMAL(14,2),
    region VARCHAR(50)
);

/* After importing the CSV into sales_data, run the queries below. */

-- 1. SELECT: display the records
SELECT *
FROM sales_data;

-- 2. WHERE: find orders with revenue greater than 10,000
SELECT order_id, customer_name, total_price, region
FROM sales_data
WHERE total_price > 10000
ORDER BY total_price DESC;

-- 3. GROUP BY + SUM: total revenue by category
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales_data
GROUP BY category
ORDER BY total_revenue DESC;

-- 4. Aggregations: total revenue, average order value, and number of orders
SELECT
    SUM(total_price) AS overall_revenue,
    AVG(total_price) AS average_order_value,
    COUNT(order_id) AS total_orders
FROM sales_data;

-- 5. GROUP BY: total quantity and revenue by region
SELECT
    region,
    SUM(quantity) AS total_quantity,
    SUM(total_price) AS total_revenue,
    COUNT(order_id) AS order_count
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;

-- 6. JOIN: join customer information to their orders.
-- The customer list is derived from the supplied sales table.
SELECT
    c.customer_name,
    s.order_id,
    s.order_date,
    s.category,
    s.total_price
FROM
    (SELECT DISTINCT customer_name FROM sales_data) AS c
INNER JOIN sales_data AS s
    ON s.customer_name = c.customer_name
ORDER BY c.customer_name, s.order_date;

-- 7. Subquery: customers whose order value is above the overall average
SELECT customer_name, order_id, total_price
FROM sales_data
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales_data
)
ORDER BY total_price DESC;

-- 8. CASE: classify orders by revenue
SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 15000 THEN 'High Value'
        WHEN total_price >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_value_category
FROM sales_data
ORDER BY total_price DESC;

-- 9. Assignment: find the top customers by total spending
SELECT
    customer_name,
    SUM(total_price) AS total_spending,
    COUNT(order_id) AS number_of_orders
FROM sales_data
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 10;

-- 10. Assignment: calculate average order value for each customer
SELECT
    customer_name,
    AVG(total_price) AS average_order_value,
    COUNT(order_id) AS number_of_orders
FROM sales_data
GROUP BY customer_name
ORDER BY average_order_value DESC;
