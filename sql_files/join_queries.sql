@"
-- =====================================
-- SQL JOIN QUERIES
-- =====================================

-- Orders with Customer Information

SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    o.quantity
FROM orders o;

-- Employee and Department Information

SELECT
    e.employee_id,
    e.department_id
FROM employees e;

-- Customer Order Summary

SELECT
    customer_id,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity
FROM orders
GROUP BY customer_id;

-- Product Sales Summary

SELECT
    product_id,
    SUM(quantity) AS total_sold
FROM orders
GROUP BY product_id
ORDER BY total_sold DESC;

-- Order Statistics

SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    AVG(quantity) AS average_quantity
FROM orders;
"@ | Set-Content .\sql_files\join_queries.sql