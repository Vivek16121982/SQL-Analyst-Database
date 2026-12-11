-- =====================================
-- ADVANCED SQL QUERIES
-- =====================================

-- Total Employees

SELECT COUNT(*) AS Total_Employees
FROM employees;

-- Total Customers

SELECT COUNT(*) AS Total_Customers
FROM customers;

-- Total Orders

SELECT COUNT(*) AS Total_Orders
FROM orders;

-- Product Demand Analysis

SELECT
    product_id,
    SUM(quantity) AS Total_Sold
FROM orders
GROUP BY product_id
ORDER BY Total_Sold DESC;

-- Customer Purchase Analysis

SELECT
    customer_id,
    SUM(quantity) AS Total_Purchases
FROM orders
GROUP BY customer_id
ORDER BY Total_Purchases DESC;

-- Department Employee Count

SELECT
    department_id,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY department_id;

-- Average Salary

SELECT AVG(salary) AS Avg_Salary
FROM employees;