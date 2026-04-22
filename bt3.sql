CREATE DATABASE bai_tap_3;
USE bai_tap_3;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP, 
    TotalAmount DECIMAL(15, 0) NOT NULL,           
    CustomerID INT,                               
    
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);