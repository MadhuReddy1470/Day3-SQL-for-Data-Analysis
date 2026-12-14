CREATE DATABASE IF NOT EXISTS ecommerce_db;

USE ecommerce_db;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Email VARCHAR(100)
);

CREATE TABLE Products (
	product_ID INT PRIMARY KEY,
    product_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(100),
    Price DECIMAL(10,2) NOT NULL
    );
    
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Order_Date DATE NOT NULL,
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);

CREATE TABLE Order_Details (
    Detail_ID INT PRIMARY KEY,
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID)
        REFERENCES Products(Product_ID)
);

INSERT INTO Customers
(Customer_ID, Customer_Name, City, Email)
VALUES
(1, 'Rahul', 'Hyderabad', 'rahul@example.com'),
(2, 'Priya', 'Bangalore', 'priya@example.com'),
(3, 'Arjun', 'Chennai', 'arjun@example.com'),
(4, 'Sneha', 'Mumbai', 'sneha@example.com'),
(5, 'Kiran', 'Hyderabad', 'kiran@example.com'),
(6, 'Anjali', 'Delhi', 'anjali@example.com'),
(7, 'Vikram', 'Bangalore', 'vikram@example.com'),
(8, 'Divya', 'Chennai', 'divya@example.com'),
(9, 'Ravi', 'Mumbai', NULL),
(10, 'Meena', 'Delhi', 'meena@example.com');

INSERT INTO Products
(Product_ID, Product_Name, Category, Price)
VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 25000.00),
(103, 'Headphones', 'Electronics', 2500.00),
(104, 'Office Chair', 'Furniture', 7500.00),
(105, 'Study Table', 'Furniture', 12000.00),
(106, 'T-Shirt', 'Clothing', 800.00),
(107, 'Jeans', 'Clothing', 1500.00),
(108, 'Shoes', 'Footwear', 2200.00),
(109, 'Smartwatch', 'Electronics', 4500.00),
(110, 'Bookshelf', 'Furniture', 6000.00);

INSERT INTO Orders
(Order_ID, Customer_ID, Order_Date)
VALUES
(1001, 1, '2026-01-05'),
(1002, 2, '2026-01-08'),
(1003, 3, '2026-01-12'),
(1004, 1, '2026-01-20'),
(1005, 4, '2026-01-25'),
(1006, 5, '2026-02-03'),
(1007, 6, '2026-02-07'),
(1008, 2, '2026-02-12'),
(1009, 7, '2026-02-18'),
(1010, 8, '2026-02-25'),
(1011, 3, '2026-03-02'),
(1012, 5, '2026-03-08'),
(1013, 1, '2026-03-15'),
(1014, 6, '2026-03-21'),
(1015, 4, '2026-03-28');

INSERT INTO Order_Details
(Detail_ID, Order_ID, Product_ID, Quantity)
VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1002, 109, 1),
(5, 1003, 104, 2),
(6, 1004, 106, 3),
(7, 1004, 107, 2),
(8, 1005, 105, 1),
(9, 1006, 108, 2),
(10, 1006, 106, 2),
(11, 1007, 101, 1),
(12, 1007, 103, 1),
(13, 1008, 109, 2),
(14, 1009, 104, 1),
(15, 1009, 105, 1),
(16, 1010, 107, 3),
(17, 1010, 108, 1),
(18, 1011, 102, 2),
(19, 1011, 103, 2),
(20, 1012, 106, 4),
(21, 1013, 101, 1),
(22, 1013, 109, 1),
(23, 1014, 105, 2),
(24, 1015, 104, 2),
(25, 1015, 108, 2);

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records
FROM Customers
UNION ALL

SELECT 'Products', COUNT(*)
FROM Products
UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders
UNION ALL

SELECT 'Order_Details', COUNT(*)
FROM Order_Details;
