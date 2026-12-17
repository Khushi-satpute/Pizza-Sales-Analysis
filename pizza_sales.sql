CREATE DATABASE pizza_sales;
USE pizza_sales;
SHOW TABLES;
SELECT COUNT(*) AS total_rows
FROM pizza_sales;
SELECT *
FROM pizza_sales
LIMIT 10;
DESCRIBE pizza_sales;

-- Check duplicate records
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `ï»¿order_details_id`) AS unique_ids
FROM pizza_sales;

-- Check missing values
SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(pizza_id IS NULL OR pizza_id = '') AS missing_pizza_id,
    SUM(quantity IS NULL) AS missing_quantity,
    SUM(order_date IS NULL OR order_date = '') AS missing_order_date,
    SUM(order_time IS NULL OR order_time = '') AS missing_order_time,
    SUM(unit_price IS NULL) AS missing_unit_price,
    SUM(total_price IS NULL) AS missing_total_price
FROM pizza_sales;

-- Check date format
SELECT DISTINCT order_date
FROM pizza_sales
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `ï»¿order_details_id`) AS unique_ids,
    COUNT(*) - COUNT(DISTINCT `ï»¿order_details_id`) AS duplicate_ids
FROM pizza_sales;

SELECT
    SUM(pizza_size IS NULL OR pizza_size = '') AS missing_pizza_size,
    SUM(pizza_category IS NULL OR pizza_category = '') AS missing_pizza_category,
    SUM(pizza_ingredients IS NULL OR pizza_ingredients = '') AS missing_pizza_ingredients,
    SUM(pizza_name IS NULL OR pizza_name = '') AS missing_pizza_name
FROM pizza_sales;

SELECT
    SUM(quantity <= 0) AS invalid_quantity,
    SUM(unit_price <= 0) AS invalid_unit_price,
    SUM(total_price <= 0) AS invalid_total_price
FROM pizza_sales;

SELECT
    MIN(order_date) AS first_date,
    MAX(order_date) AS last_date,
    MIN(order_time) AS earliest_time,
    MAX(order_time) AS latest_time
FROM pizza_sales;
SELECT
    COUNT(*) AS total_rows,
    SUM(
        STR_TO_DATE(order_date, '%d-%m-%y') IS NULL
    ) AS invalid_dates
FROM pizza_sales;
SELECT
    COUNT(*) AS total_rows,
    SUM(
        STR_TO_DATE(order_time, '%H:%i:%s') IS NULL
    ) AS invalid_times
FROM pizza_sales;
CREATE TABLE pizza_sales_cleaned AS
SELECT
    `ï»¿order_details_id` AS order_details_id,
    order_id,
    pizza_id,
    quantity,
    STR_TO_DATE(order_date, '%d-%m-%y') AS order_date,
    STR_TO_DATE(order_time, '%H:%i:%s') AS order_time,
    unit_price,
    total_price,
    pizza_size,
    pizza_category,
    pizza_ingredients,
    pizza_name
FROM pizza_sales;
SELECT COUNT(*) AS total_rows
FROM pizza_sales_cleaned;
DESCRIBE pizza_sales_cleaned;
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(*) AS total_order_details,
    SUM(quantity) AS total_pizzas_sold,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales_cleaned;
SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales_cleaned
GROUP BY pizza_category
ORDER BY total_revenue DESC;
SELECT
    pizza_category,
    SUM(quantity) AS pizzas_sold
FROM pizza_sales_cleaned
GROUP BY pizza_category
ORDER BY pizzas_sold DESC;
SELECT
    pizza_size,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales_cleaned
GROUP BY pizza_size
ORDER BY total_revenue DESC;
SELECT
    pizza_name,
    SUM(quantity) AS pizzas_sold
FROM pizza_sales_cleaned
GROUP BY pizza_name
ORDER BY pizzas_sold DESC
LIMIT 10;
SELECT
    pizza_name,
    SUM(quantity) AS pizzas_sold
FROM pizza_sales_cleaned
GROUP BY pizza_name
ORDER BY pizzas_sold ASC
LIMIT 10;
SELECT
    DAYNAME(order_date) AS day_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales_cleaned
GROUP BY DAYOFWEEK(order_date), DAYNAME(order_date)
ORDER BY DAYOFWEEK(order_date);
SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales_cleaned
GROUP BY HOUR(order_time)
ORDER BY order_hour;
SELECT
    ROUND(
        SUM(total_price) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM pizza_sales_cleaned;
SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS category_revenue,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price)
         FROM pizza_sales_cleaned),
        2
    ) AS revenue_percentage
FROM pizza_sales_cleaned
GROUP BY pizza_category
ORDER BY revenue_percentage DESC;
SELECT
    order_date,
    ROUND(SUM(total_price), 2) AS daily_revenue
FROM pizza_sales_cleaned
GROUP BY order_date
ORDER BY order_date;SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales_cleaned
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;
SELECT
    ROUND(
        SUM(quantity) / COUNT(DISTINCT order_id),
        2
    ) AS average_pizzas_per_order
FROM pizza_sales_cleaned;
SELECT
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(total_price), 2) AS monthly_revenue
FROM pizza_sales_cleaned
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);