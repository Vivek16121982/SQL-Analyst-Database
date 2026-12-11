-- =====================================
-- SUBQUERY EXAMPLES
-- =====================================

-- Employees earning above average salary

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

-- Employees earning minimum salary

SELECT *
FROM employees
WHERE salary =
(
    SELECT MIN(salary)
    FROM employees
);

-- Employees earning maximum salary

SELECT *
FROM employees
WHERE salary =
(
    SELECT MAX(salary)
    FROM employees
);

-- Products with highest sales quantity

SELECT *
FROM orders
WHERE quantity =
(
    SELECT MAX(quantity)
    FROM orders
);