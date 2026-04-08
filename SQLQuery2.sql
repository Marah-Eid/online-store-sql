CREATE DATABASE StoreDB;

USE StoreDB;
GO

CREATE TABLE Users (
    Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Age INT
);

CREATE TABLE Orders (
    Id INT PRIMARY KEY,
    UserId INT,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);
--Task1
INSERT INTO Users (Id, Name, Email, Age)
VALUES 
(1, 'Ahmad', 'ahmad@gmail.com', 25),
(2, 'Ali', 'ali@gmail.com', 30),
(3, 'Sara', 'sara@gmail.com', 22);
--Task2
INSERT INTO Orders (Id,UserId,ProductName,Price)
VALUES 
(1, 1, 'Laptop', 800),
(2, 2, 'Phone', 500),
(3, 1, 'Mouse', 20),
(4, 3, 'Keyboard', 50);
--Task3
INSERT INTO Users (Id, Name, Age)
VALUES (4, 'Omar', 28);
--Task4
UPDATE Users
SET Email = 'sara_new@gmail.com'
WHERE Name = 'Sara';
--Task5
UPDATE Orders
SET Price = Price + 10;
--Task6
UPDATE Users
SET Name = 'Ali Ahmad'
WHERE Id = 2;

--Task7
DELETE FROM Users
WHERE Id = 4;
--Task8
DELETE FROM Orders
WHERE Price < 50;
--Task9
DELETE FROM Orders
WHERE UserId = 3;
--Task10
Select * From Users;
--Task11
SELECT Name, Email
FROM Users;
--Task12
SELECT *
FROM Users
WHERE Age > 25;
--Task13
SELECT *
FROM Users
WHERE Name LIKE 'A%';
--Task14
SELECT *
FROM Users
WHERE Email IS NULL;
--Task15
SELECT *
FROM Orders
WHERE Price BETWEEN 50 AND 800;
--Task16
SELECT *
FROM Orders
WHERE ProductName LIKE '%Phone%';
--Task17
SELECT *
FROM Orders
ORDER BY Price DESC;
--Task18
SELECT Name
FROM Users
WHERE Age < 30
ORDER BY Name ASC;
--Task19
SELECT *
FROM Orders
WHERE Price > 100 AND UserId = 1;
--Task20
SELECT *
FROM Users
WHERE Age BETWEEN 20 AND 30
AND Name LIKE '%a%'; 
