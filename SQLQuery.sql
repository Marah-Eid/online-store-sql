-- Task 1
CREATE DATABASE OnlineStore;
GO
USE OnlineStore;
GO

-- Task 2
CREATE TABLE Users (
    Id INT PRIMARY KEY,
    Name VARCHAR(50)
);

-- Task 3
ALTER TABLE Users
ADD Email VARCHAR(100) UNIQUE;

-- Task 4
ALTER TABLE Users
ALTER COLUMN Email VARCHAR(100) NOT NULL;

-- Task 5
CREATE TABLE Products (
    Id INT PRIMARY KEY,
    Name VARCHAR(100),
    Price DECIMAL(10,2)
);

-- Task 6
ALTER TABLE Products
ALTER COLUMN Price DECIMAL(10,2) NOT NULL;

-- Task 7
CREATE TABLE Orders (
    Id INT PRIMARY KEY,
    UserId INT,
    FOREIGN KEY (UserId) REFERENCES Users(Id)
);

-- Task 8
ALTER TABLE Orders
ADD OrderDate DATETIME;

-- Task 9
ALTER TABLE Orders
ADD CONSTRAINT DF_Orders_OrderDate
DEFAULT GETDATE() FOR OrderDate;

-- Task 10
CREATE TABLE OrderProducts (
    OrderId INT,
    ProductId INT,
    PRIMARY KEY (OrderId, ProductId),
    FOREIGN KEY (OrderId) REFERENCES Orders(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id)
);

-- Task 11
CREATE TABLE Categories (
    Id INT PRIMARY KEY,
    Name VARCHAR(100)
);

ALTER TABLE Products
ADD CategoryId INT;

ALTER TABLE Products
ADD FOREIGN KEY (CategoryId) REFERENCES Categories(Id);

-- Task 12
CREATE TABLE Employees (
    Id INT PRIMARY KEY,
    Name VARCHAR(100),
    ManagerId INT,
    FOREIGN KEY (ManagerId) REFERENCES Employees(Id)
);

-- Task 13
ALTER TABLE Users
ADD Phone VARCHAR(20);

ALTER TABLE Users
DROP COLUMN Phone;

-- Task 14
ALTER TABLE Users
ALTER COLUMN Name VARCHAR(100);

-- Task 15
CREATE TABLE Customers (
    Id INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20)
);

-- Task 16
CREATE TABLE Payments (
    Id INT PRIMARY KEY,
    OrderId INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (OrderId) REFERENCES Orders(Id)
);

-- Task 17
CREATE TABLE Students (
    Id INT PRIMARY KEY,
    Name VARCHAR(100)
);

-- Task 18
CREATE TABLE Courses (
    Id INT PRIMARY KEY,
    Title VARCHAR(100)
);

-- Task 19
CREATE TABLE StudentCourses (
    StudentId INT,
    CourseId INT,
    PRIMARY KEY (StudentId, CourseId),
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (CourseId) REFERENCES Courses(Id)
);

-- Task 20
CREATE TABLE Logs (
    Id INT PRIMARY KEY,
    Message VARCHAR(255),
    CreatedAt DATETIME
);

-- Task 21
TRUNCATE TABLE Logs;

-- Task 22
ALTER TABLE Logs
DROP COLUMN Message;

-- Task 23
DROP TABLE Logs;

-- Task 24
CREATE TABLE AutoTable (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100)
);

-- Task 25
CREATE TABLE ExampleTable (
    RequiredColumn VARCHAR(100) NOT NULL,
    OptionalColumn VARCHAR(100)
);

-- Task 26
CREATE TABLE Books (
    Id INT PRIMARY KEY,
    Title VARCHAR(100),
    Price DECIMAL(10,2)
);

-- Task 27
CREATE TABLE Authors (
    Id INT PRIMARY KEY,
    Name VARCHAR(100)
);

ALTER TABLE Books
ADD AuthorId INT;

ALTER TABLE Books
ADD FOREIGN KEY (AuthorId) REFERENCES Authors(Id);

-- Task 28
CREATE TABLE OnlyIds (
    Id INT PRIMARY KEY
);

-- Task 29
CREATE TABLE MixedData (
    NumberColumn INT,
    TextColumn VARCHAR(100),
    DateColumn DATETIME
);

-- Task 30
CREATE TABLE UniqueExample (
    Id INT PRIMARY KEY,
    Email VARCHAR(100)
);

ALTER TABLE UniqueExample
ADD CONSTRAINT UQ_UniqueExample_Email UNIQUE (Email);