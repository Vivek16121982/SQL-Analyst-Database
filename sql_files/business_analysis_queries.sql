-- =====================================
-- BUSINESS ANALYSIS QUERIES
-- =====================================

-- Total Orders

SELECT COUNT(*) AS Total_Orders
FROM orders;

-- Total Quantity Sold

SELECT SUM(quantity) AS Total_Quantity_Sold
FROM orders;

-- Average Quantity per Order

SELECT AVG(quantity) AS Average_Quantity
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
    SUM(quantity) AS Total_Purchased
FROM orders
GROUP BY customer_id
ORDER BY Total_Purchased DESC;

-- Most Active Customers

SELECT
    customer_id,
    COUNT(*) AS Order_Count
FROM orders
GROUP BY customer_id
ORDER BY Order_Count DESC;

-- Order Distribution

SELECT
    quantity,
    COUNT(*) AS Frequency
FROM orders
GROUP BY quantity;