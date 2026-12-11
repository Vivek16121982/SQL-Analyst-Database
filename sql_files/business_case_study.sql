-- =====================================
-- BUSINESS CASE STUDY QUESTIONS
-- =====================================

-- Q1. How many employees are in the company?

SELECT COUNT(*) AS Total_Employees
FROM employees;

-- Q2. What is the average salary of employees?

SELECT AVG(salary) AS Average_Salary
FROM employees;

-- Q3. Which employee has the highest salary?

SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1;

-- Q4. How many orders have been placed?

SELECT COUNT(*) AS Total_Orders
FROM orders;

-- Q5. Which product is sold the most?

SELECT
    product_id,
    SUM(quantity) AS Total_Sold
FROM orders
GROUP BY product_id
ORDER BY Total_Sold DESC;

-- Q6. Which customer placed the most orders?

SELECT
    customer_id,
    COUNT(*) AS Order_Count
FROM orders
GROUP BY customer_id
ORDER BY Order_Count DESC;

-- Q7. What is the minimum salary?

SELECT MIN(salary) AS Minimum_Salary
FROM employees;

-- Q8. What is the maximum salary?

SELECT MAX(salary) AS Maximum_Salary
FROM employees;