-- =====================================
-- SQL INTERVIEW QUERIES
-- =====================================

-- WHERE Clause

SELECT *
FROM employees
WHERE salary > 50000;

-- GROUP BY

SELECT
    department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department;

-- HAVING

SELECT
    department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;

-- ORDER BY

SELECT *
FROM employees
ORDER BY salary DESC;

-- INNER JOIN

SELECT
    e.emp_id,
    e.emp_name,
    d.department
FROM employees e
INNER JOIN departments d
ON e.department = d.department;

-- LEFT JOIN

SELECT
    e.emp_id,
    e.emp_name,
    d.department
FROM employees e
LEFT JOIN departments d
ON e.department = d.department;

-- SUBQUERY

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

-- CASE Statement

SELECT
    emp_name,
    salary,
    CASE
        WHEN salary >= 70000 THEN 'High'
        WHEN salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS Salary_Category
FROM employees;

-- VIEW Example

CREATE VIEW high_salary_employees AS
SELECT *
FROM employees
WHERE salary > 60000;