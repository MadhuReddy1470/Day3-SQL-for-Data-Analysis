USE ecommerce_db;
-- Query 1: Retrieve all customer records
SELECT * FROM Customers;

-- Query 2: Find customers from Hyderabad
SELECT *
FROM Customers
WHERE City = 'Hyderabad';

-- Query 3: Sort products by price
SELECT Product_ID, Product_Name, Category, Price
FROM Products
ORDER BY Price DESC;

-- Query 4: Product price analysis
SELECT
    COUNT(*) AS Total_Products,
    SUM(Price) AS Total_Price,
    AVG(Price) AS Average_Price,
    MAX(Price) AS Highest_Price,
    MIN(Price) AS Lowest_Price
FROM Products;

-- Query 5: Category-wise product analysis
SELECT
    Category,
    COUNT(*) AS Total_Products,
    SUM(Price) AS Total_Price,
    ROUND(AVG(Price), 2) AS Average_Price
FROM Products
GROUP BY Category
ORDER BY Total_Products DESC;

-- Query 6: Categories with more than two products
SELECT
    Category,
    COUNT(*) AS Total_Products
FROM Products
GROUP BY Category
HAVING COUNT(*) > 2
ORDER BY Total_Products DESC;

-- Query 7: Customer order details using INNER JOIN
SELECT
    Customers.Customer_ID,
    Customers.Customer_Name,
    Orders.Order_ID,
    Orders.Order_Date
FROM Customers
INNER JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID
ORDER BY Orders.Order_ID;
-- Query 8: Customer-wise order count using LEFT JOIN
SELECT
    Customers.Customer_ID,
    Customers.Customer_Name,
    COUNT(Orders.Order_ID) AS Total_Orders
FROM Customers
LEFT JOIN Orders
ON Customers.Customer_ID = Orders.Customer_ID
GROUP BY Customers.Customer_ID, Customers.Customer_Name
ORDER BY Total_Orders DESC, Customers.Customer_ID ASC;
-- Query 9: Product sales analysis using RIGHT JOIN
SELECT
    Products.Product_ID,
    Products.Product_Name,
    COALESCE(SUM(Order_Details.Quantity), 0) AS Total_Units_Sold
FROM Order_Details
RIGHT JOIN Products
ON Order_Details.Product_ID = Products.Product_ID
GROUP BY Products.Product_ID, Products.Product_Name
ORDER BY Total_Units_Sold DESC, Products.Product_ID ASC;


-- Query 10: Calculate total sales revenue
SELECT
    SUM(Order_Details.Quantity) AS Total_Units_Sold,
    SUM(Products.Price * Order_Details.Quantity) AS Total_Revenue
FROM Order_Details
INNER JOIN Products
ON Order_Details.Product_ID = Products.Product_ID;
-- Query 11: Category-wise sales revenue
SELECT
    Products.Category,
    SUM(Order_Details.Quantity) AS Total_Units_Sold,
    SUM(Products.Price * Order_Details.Quantity) AS Total_Revenue
FROM Order_Details
INNER JOIN Products
ON Order_Details.Product_ID = Products.Product_ID
GROUP BY Products.Category
ORDER BY Total_Revenue DESC;
-- Query 12: Month-wise sales revenue
SELECT
    DATE_FORMAT(Orders.Order_Date, '%Y-%m') AS Sales_Month,
    COUNT(DISTINCT Orders.Order_ID) AS Total_Orders,
    SUM(Order_Details.Quantity) AS Total_Units_Sold,
    SUM(Products.Price * Order_Details.Quantity) AS Total_Revenue
FROM Orders
INNER JOIN Order_Details
ON Orders.Order_ID = Order_Details.Order_ID
INNER JOIN Products
ON Order_Details.Product_ID = Products.Product_ID
GROUP BY Sales_Month
ORDER BY Sales_Month ASC;
-- Query 13: Products priced above average
SELECT
    Product_ID,
    Product_Name,
    Category,
    Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
)
ORDER BY Price DESC;
-- Query 14: Calculate Average Revenue Per User
SELECT
    SUM(p.Price * od.Quantity) AS Total_Revenue,
    COUNT(DISTINCT c.Customer_ID) AS Total_Customers,
    ROUND(
        SUM(p.Price * od.Quantity) /
        COUNT(DISTINCT c.Customer_ID), 2
    ) AS ARPU
FROM Customers c
LEFT JOIN Orders o
ON c.Customer_ID = o.Customer_ID
LEFT JOIN Order_Details od
ON o.Order_ID = od.Order_ID
LEFT JOIN Products p
ON od.Product_ID = p.Product_ID;
-- Query 15: Identify customers with missing emails
SELECT
    Customer_ID,
    Customer_Name,
    City,
    Email
FROM Customers
WHERE Email IS NULL;
-- Query 16: Create a sales summary view
CREATE OR REPLACE VIEW Sales_Summary AS
SELECT
    o.Order_ID,
    o.Order_Date,
    c.Customer_Name,
    p.Product_Name,
    p.Category,
    od.Quantity,
    p.Price,
    (p.Price * od.Quantity) AS Revenue
FROM Orders o
INNER JOIN Customers c
ON o.Customer_ID = c.Customer_ID
INNER JOIN Order_Details od
ON o.Order_ID = od.Order_ID
INNER JOIN Products p
ON od.Product_ID = p.Product_ID;
-- Query 17: Retrieve data from Sales Summary View
SELECT *
FROM Sales_Summary
ORDER BY Order_ID, Product_Name;

SELECT * FROM Sales_Summary;
-- Query 18: Analyze query before creating an index
EXPLAIN
SELECT *
FROM Orders
WHERE Order_Date BETWEEN '2026-02-01' AND '2026-02-28';

-- Query 19: Create an index on Order_Date
CREATE INDEX idx_order_date
ON Orders(Order_Date);
-- Query 20: Analyze query after creating an index
EXPLAIN
SELECT *
FROM Orders
WHERE Order_Date BETWEEN '2026-02-01' AND '2026-02-28';
