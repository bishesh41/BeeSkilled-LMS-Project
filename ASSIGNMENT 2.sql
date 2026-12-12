CREATE DATABASE sales_analysis;

USE sales_analysis;

SHOW TABLES;

SELECT * FROM sales;

SELECT customer_name, category, total_price
FROM sales;
SELECT * FROM sales
LIMIT 10;

SELECT * FROM sales
WHERE region = 'West';

SELECT * FROM sales
WHERE total_price > 10000;

SELECT * FROM sales
WHERE category = 'Clothing';

SELECT * FROM sales
ORDER BY total_price DESC;

SELECT * FROM sales
ORDER BY total_price ASC;

SELECT SUM(total_price) AS total_revenue
FROM sales;

SELECT AVG(total_price) AS average_order_value
FROM sales;

SELECT COUNT(*) AS total_orders
FROM sales;

SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category;

SELECT
    region,
    SUM(total_price) AS regional_sales
FROM sales
GROUP BY region;

SELECT
    category,
    SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

CREATE TABLE customers AS
SELECT DISTINCT customer_name
FROM sales;

SELECT * FROM customers;

SELECT
    s.order_id,
    c.customer_name,
    s.category,
    s.total_price
FROM sales s
INNER JOIN customers c
ON s.customer_name = c.customer_name;

SELECT
    c.customer_name,
    s.order_id,
    s.total_price
FROM customers c
LEFT JOIN sales s
ON c.customer_name = s.customer_name;

SELECT *
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
);

SELECT *
FROM sales
WHERE total_price = (
    SELECT MAX(total_price)
    FROM sales
);

SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 15000 THEN 'High'
        WHEN total_price >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM sales;

/*TOP 5 CUSTOMERS*/
SELECT
    customer_name,
    SUM(total_price) AS total_spending
FROM sales
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 5;

/*AVG ORDER VALUE*/
SELECT
    SUM(total_price) / COUNT(DISTINCT order_id)
    AS average_order_value
FROM sales;