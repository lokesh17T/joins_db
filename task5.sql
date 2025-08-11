-- Drop tables if they exist (for re-run safety)
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;

-- Create Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert Customers
INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1, 'Ravi Kumar', 'Hyderabad'),
(2, 'Priya Sharma', 'Bangalore'),
(3, 'Anil Reddy', 'Chennai'),
(4, 'Sneha Gupta', 'Delhi'),
(5, 'Rahul Verma', 'Mumbai');  -- Added to avoid foreign key error

-- Insert Orders
INSERT INTO Orders (order_id, customer_id, product, amount) VALUES
(101, 1, 'Laptop', 55000.00),
(102, 1, 'Mouse', 500.00),
(103, 2, 'Keyboard', 1500.00),
(104, 4, 'Monitor', 12000.00),
(105, 5, 'Printer', 8000.00);  -- Now valid because customer_id 5 exists

/* ===============================
   QUERIES USING DIFFERENT JOINS
   =============================== */

-- 1. INNER JOIN: Only matching rows in both tables
SELECT c.customer_id, c.customer_name, o.product, o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN: All customers + orders if available
SELECT c.customer_id, c.customer_name, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN: All orders + customer details if available
SELECT c.customer_id, c.customer_name, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- 4. FULL OUTER JOIN (MySQL alternative using UNION)
SELECT c.customer_id, c.customer_name, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id

UNION

SELECT c.customer_id, c.customer_name, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;
