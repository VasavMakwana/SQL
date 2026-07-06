-- Create the database
CREATE DATABASE DataDigger;

-- Switch to the newly created database
USE DataDigger;

-- 1. Customers Table (image_636767.png)
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Address VARCHAR(255)
);

-- 3. Products Table (image_63678c.png) - Created first to reference in OrderDetails
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(150) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL
);

-- 2. Orders Table (image_636767.png)
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- 4. OrderDetails Table (image_63678c.png)
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);

-- Insert at least 5 sample customers
INSERT INTO Customers (Name, Email, Address) VALUES
('Vasav', 'vasavmakwana@gmail.com', 'Ahmedabad, Gujrat'),
('Dev', 'chavdadev@gmail.com', '999 New Way, Noida'),
('Manish', 'manishmakwana@gmail.com', 'Rajkot, Gujrat'),
('Jainil', 'jainilpatel13@gmail.com', 'Ahmedabad, Gujrat'),
('Jayrudra', 'jayrudrasinghchavda@gmail.com', 'Ahmedabad, Gujrat');

-- Retrieve all customer details
SELECT * FROM Customers;

-- Update a customer's address
UPDATE Customers 
SET Address = '999 New Address St' 
WHERE CustomerID = 2;

-- Display all customers whose name is 'Alice'
SELECT * FROM Customers 
WHERE Name LIKE 'Alice%';

-- Delete a customer using their CustomerID
DELETE FROM Customers 
WHERE CustomerID = 5;

-- Insert at least 5 sample orders
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 1500.00),
(2, CURDATE() - INTERVAL 10 DAY, 450.00),
(3, CURDATE() - INTERVAL 45 DAY, 2500.00), 
(4, CURDATE() - INTERVAL 2 DAY, 80.00),
(1, CURDATE() - INTERVAL 12 DAY, 600.00);

-- Retrieve all orders made by a specific customer (e.g., CustomerID = 1)
SELECT * FROM Orders 
WHERE CustomerID = 1;

-- Update an order's total amount
UPDATE Orders 
SET TotalAmount = 1600.00 
WHERE OrderID = 1;

-- Retrieve orders placed in the last 30 days
SELECT * FROM Orders 
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Retrieve the highest, lowest, and average order amount using aggregate functions
SELECT 
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;

-- Delete an order using its OrderID
DELETE FROM Orders 
WHERE OrderID = 5;

-- Insert at least 5 sample products (Prices mapped roughly to INR style scale)
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Mouse', 600.00, 50),
('Mechanical Keyboard', 2200.00, 15),
('Gaming Headset', 1500.00, 0), -- Out of stock example
('USB-C Cable', 400.00, 100),
('Bluetooth Speaker', 1800.00, 25);

-- Retrieve all products sorted by price in descending order
SELECT * FROM Products 
ORDER BY Price DESC;

-- Update the price of a specific product
UPDATE Products 
SET Price = 650.00 
WHERE ProductID = 1;

-- Retrieve products whose price is between ₹500 and ₹2000
SELECT * FROM Products 
WHERE Price BETWEEN 500.00 AND 2000.00;

-- Retrieve the most expensive and cheapest product using MAX() and MIN()
SELECT * FROM Products WHERE Price = (SELECT MAX(Price) FROM Products)
UNION
SELECT * FROM Products WHERE Price = (SELECT MIN(Price) FROM Products);

-- Delete a product if it's out of stock
DELETE FROM Products 
WHERE Stock = 0;

-- Insert at least 5 sample records into the OrderDetails table
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 2, 1300.00),
(1, 4, 1, 1800.00),
(2, 4, 1, 1800.00),
(3, 2, 1, 2200.00),
(4, 1, 1, 650.00);

-- Retrieve all order details for a specific order (e.g., OrderID = 1)
SELECT * FROM OrderDetails 
WHERE OrderID = 1;

-- Calculate the total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS TotalRevenue 
FROM OrderDetails;

-- Count how many times a specific product has been sold using COUNT()
SELECT COUNT(*) AS TimesSold 
FROM OrderDetails 
WHERE ProductID = 1;

-- Retrieve the top 3 most ordered products
SELECT ProductID, SUM(Quantity) AS TotalQuantityOrdered
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantityOrdered DESC
LIMIT 3;