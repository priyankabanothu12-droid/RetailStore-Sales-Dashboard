CREATE DATABASE RetailStoreDB;

USE RetailStoreDB;

CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name VARCHAR(50),
  City VARCHAR(50)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(50),
  Category VARCHAR(50),
  Price DECIMAL(10,2)
);

CREATE TABLE Sales (
  SaleID INT PRIMARY KEY,
  CustomerID INT,
  ProductID INT,
  Quantity INT,
  SaleDate DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
