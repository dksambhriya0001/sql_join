use assignment;

-- ** TABLE 1 CREATION USING CREATE FUNCTION **
select * from customers;

-- ** TABLE 2 CREATION USING CREATE FUNCTION **
select * from orders;

-- ** TABLE 3 CREATION USING CREATE FUNCTION **
select * from payments;

-- ** TABLE 4 CREATION USING CREATE FUNCTION **
select * from employees;

-- Question 1. Retrieve all customers who have placed at least one order.
select distinct customers.customerid, customers.CustomerName, customers.city 
from customers
inner join orders on customers.CustomerID = orders.CustomerID; 
-- it will give all the customers who have placed at least one order.

-- Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.
select c.customerid, c.customername, c.city, o.orderid, o.orderdate, o.amount
from customers c 
left join orders o on c.customerid = o.customerid;
-- it will give all the customers and their orders, including customers who have not placed any orders.

-- Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers.
select c.customerid, c.customername, c.city, o.orderid, o.orderdate, o.amount
from orders o 
LEFT JOIN customers c on c.customerid = o.customerid;
-- it will give all the orders and their corresponding customers, including orders placed by unknown customers.

-- Question 4. Display all customers and orders, whether matched or not.
SELECT c.CustomerID, c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount
FROM customers c
RIGHT JOIN orders o ON o.CustomerID = c.CustomerID;

-- Question 5. Find customers who have not placed any orders.
SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- Question 6. Retrieve customers who made payments but did not place any orders.
select distinct c.customername, c.customerid, c.city, p.paymentid, p.paymentdate, o.orderid
from customers c 
inner join payments p on c.customerid = p.customerid
left join orders o 
on c.customerid = o.customerid
where o.orderid is null;
-- it will give all the customers who made payments but did not place any orders.

-- Question 7. Generate a list of all possible combinations between Customers and Orders.
SELECT c.CustomerID, c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount
from customers c, orders o;
-- it will give all possible combinations between Customers and Orders.

-- Question 8. Show all customers along with order and payment amounts in one table.
SELECT c.CustomerID, c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount AS OrderAmount, p.PaymentID, p.PaymentDate, p.Amount AS PaymentAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN Payments p ON c.CustomerID = p.CustomerID;
-- it will give all customers along with order and payment amounts in one table.

-- Question 9. Retrieve all customers who have both placed orders and made payments.
SELECT c.CustomerID, c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount AS OrderAmount, p.PaymentID, p.PaymentDate, p.Amount AS PaymentAmount
FROM Customers c
inner JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Payments p ON c.CustomerID = p.CustomerID;


