CREATE DATABASE DataTransformer;
USE DataTransformer;


CREATE TABLE Customers(
CustomerID INT PRIMARY KEY,
FirstName VARCHAR(20),
LastName VARCHAR(20),
Email VARCHAR(50),
RegistrationDate DATE
);

INSERT INTO Customers VALUES
(1,'John','Doe','john@gmail.com','2023-01-10'),
(2,'Jane','Smith','jane@gmail.com','2023-02-15'),
(3,'Mike','Brown','mike@gmail.com','2023-03-20');


CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate DATE,
TotalAmount DECIMAL(10,2),
FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(101,1,'2023-07-01',1500),
(102,2,'2023-07-03',800),
(103,1,'2023-08-01',2500);


CREATE TABLE Employees(
EmployeeID INT PRIMARY KEY,
FirstName VARCHAR(20),
LastName VARCHAR(20),
Department VARCHAR(20),
HireDate DATE,
Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1,'Mark','Johnson','Sales','2020-01-10',60000),
(2,'Susan','Lee','HR','2021-05-15',45000),
(3,'David','Clark','IT','2019-08-20',75000);


SELECT *
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID=o.CustomerID;


SELECT *
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID;


SELECT *
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID=o.CustomerID;


SELECT *
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID
UNION
SELECT *
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID=o.CustomerID;


SELECT *
FROM Customers
WHERE CustomerID IN
(
SELECT CustomerID
FROM Orders
WHERE TotalAmount >
(SELECT AVG(TotalAmount) FROM Orders)
);


SELECT *
FROM Employees
WHERE Salary >
(SELECT AVG(Salary) FROM Employees);


SELECT YEAR(OrderDate),MONTH(OrderDate)
FROM Orders;


SELECT DATEDIFF(CURDATE(),OrderDate)
FROM Orders;


SELECT DATE_FORMAT(OrderDate,'%d-%M-%Y')
FROM Orders;


SELECT CONCAT(FirstName,' ',LastName) AS FullName
FROM Customers;


SELECT REPLACE('John','John','Jonathan');


SELECT UPPER(FirstName),LOWER(LastName)
FROM Customers;


SELECT TRIM(' john@gmail.com ');


SELECT OrderID,
TotalAmount,
SUM(TotalAmount)
OVER(ORDER BY OrderID) AS RunningTotal
FROM Orders;


SELECT OrderID,
TotalAmount,
RANK() OVER(ORDER BY TotalAmount DESC) AS Ranking
FROM Orders;


SELECT OrderID,
TotalAmount,
CASE
WHEN TotalAmount>1000 THEN '10% OFF'
WHEN TotalAmount>500 THEN '5% OFF'
ELSE 'No Discount'
END AS Discount
FROM Orders;


SELECT EmployeeID,
Salary,
CASE
WHEN Salary>=70000 THEN 'High'
WHEN Salary>=50000 THEN 'Medium'
ELSE 'Low'
END AS Category
FROM Employees;