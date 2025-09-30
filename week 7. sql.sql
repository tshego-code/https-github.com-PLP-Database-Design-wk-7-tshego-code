/*
==================================================
  Student Name   : Tshegofatso Moloto
  Course         : PLP Academy - Software Engineering
  Assignment     : Week 7 - Database Design and Normalization
  Database Used  : salesdb
  Submission Date: 17-09-2025
==================================================

  Notes:
  - This assignment demonstrates normalization 
    from 1NF to 2NF.
  - The queries create new tables to show the 
    normalized structure.
  - Comments are included for clarity.
==================================================
*/

-- ===============================================
-- Question 1: Transform ProductDetail to 1NF
-- Each row represents a single product for an order
-- ===============================================

-- Creating a new table for 1NF
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(50),
    Product VARCHAR(50)
);

-- Inserting data where each row has only one product
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Verify transformation
SELECT * FROM ProductDetail_1NF;

-- ===============================================
-- Question 2: Transform OrderDetails to 2NF
-- Removing partial dependencies
-- ===============================================

-- Step 1: Create Orders table (OrderID -> CustomerName)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Step 2: Create OrderItems table (OrderID + Product -> Quantity)
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO OrderItems (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Verify transformations
SELECT * FROM Orders;
SELECT * FROM OrderItems;