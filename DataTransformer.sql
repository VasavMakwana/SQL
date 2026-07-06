CREATE DATABASE DataTransformerDB;
USE DataTransformerDB;

-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

-- 2. Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10, 2)
);

-- Insert into Customers
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

-- Insert into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

-- Insert into Employees
INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

SELECT 
    o.OrderID, 
    o.OrderDate, 
    o.TotalAmount, 
    c.CustomerID, 
    c.FirstName, 
    c.LastName, 
    c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;


SELECT 
    c.CustomerID, 
    c.FirstName, 
    c.LastName, 
    o.OrderID, 
    o.OrderDate, 
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT 
    o.OrderID, 
    o.OrderDate, 
    o.TotalAmount, 
    c.CustomerID, 
    c.FirstName, 
    c.LastName
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT 
    c.CustomerID, 
    c.FirstName, 
    c.LastName, 
    o.OrderID, 
    o.TotalAmount
FROM Customers c
FULL OUTER JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT CustomerID, FirstName, LastName, Email
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID 
    FROM Orders 
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

SELECT EmployeeID, FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT 
    OrderID, 
    OrderDate,
    EXTRACT(YEAR FROM OrderDate) AS OrderYear,
    EXTRACT(MONTH FROM OrderDate) AS OrderMonth
FROM Orders;

SELECT 
    OrderID, 
    OrderDate,
    CURRENT_DATE() AS CurrentDate_Val,
    DATEDIFF(CURRENT_DATE(), OrderDate) AS DaysDifference -- MySQL standard
    -- For SQL Server use: DATEDIFF(day, OrderDate, GETDATE())
    -- For PostgreSQL use: CURRENT_DATE - OrderDate
FROM Orders;

-- SQL Server syntax (Commonly used for specific format masks)
SELECT OrderID, FORMAT(OrderDate, 'dd-MMM-yyyy') AS FormattedDate FROM Orders;

-- MySQL equivalent
-- SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate FROM Orders;

SELECT 
    CustomerID, 
    CONCAT(FirstName, ' ', LastName) AS FullName 
FROM Customers;

SELECT 
    CustomerID, 
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName 
FROM Customers;


SELECT 
    CustomerID, 
    UPPER(FirstName) AS UpperFirstName, 
    LOWER(LastName) AS LowerLastName
FROM Customers;

SELECT 
    CustomerID, 
    TRIM(Email) AS CleanedEmail 
FROM Customers;

SELECT 
    OrderID, 
    CustomerID, 
    OrderDate, 
    TotalAmount,
    SUM(TotalAmount) OVER(ORDER BY OrderDate, OrderID) AS RunningTotal
FROM Orders;

SELECT 
    OrderID, 
    CustomerID, 
    TotalAmount,
    RANK() OVER(ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

SELECT 
    OrderID, 
    CustomerID, 
    TotalAmount,
    CASE 
        WHEN TotalAmount > 1000 THEN '10% Off'
        WHEN TotalAmount > 500 THEN '5% Off'
        ELSE 'No Discount'
    END AS DiscountTier
FROM Orders;

SELECT 
    EmployeeID, 
    FirstName, 
    LastName, 
    Salary,
    CASE 
        WHEN Salary >= 70000 THEN 'High'
        WHEN Salary >= 50000 AND Salary < 70000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

