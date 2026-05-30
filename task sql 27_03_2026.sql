create database shopping;
use shopping;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, 'Amit', 'Delhi'),
(2, 'Sneha', 'Mumbai'),
(3, 'Arjun', 'Hyderabad'),
(4, 'Priya', 'Delhi'),
(5, 'Suresh', 'Mumbai'),
(6, 'Anjali', 'Hyderabad'),
(7, 'Rahul', 'Chennai'),
(8, 'Akash', 'Delhi'),
(9, 'Meena', 'Mumbai'),
(10, 'Ayesha', 'Hyderabad');

INSERT INTO orders VALUES
(101, 1, 'Laptop', 55000, '2025-01-10'),
(102, 2, 'Mobile', 25000, '2025-01-12'),
(103, 3, 'Smart Watch', 12000, '2025-01-15'),
(104, 4, 'Laptop Pro', 75000, '2025-01-18'),
(105, 5, 'Speaker', 15000, '2025-01-20'),
(106, 6, 'Mobile Pro', 35000, '2025-01-22'),
(107, 7, 'Tablet', 18000, '2025-01-25'),
(108, 8, 'Laptop', 65000, '2025-01-28'),
(109, 9, 'Smart TV', 45000, '2025-02-01'),
(110, 10, 'Speaker Pro', 22000, '2025-02-03'),
(111, 1, 'Mobile', 28000, '2025-02-05'),
(112, 2, 'Laptop Pro', 80000, '2025-02-07'),
(113, 3, 'Smart Phone', 30000, '2025-02-10'),
(114, 4, 'Speaker', 14000, '2025-02-12'),
(115, 5, 'Mobile Pro', 42000, '2025-02-15');


select *
from customers;

select *
from orders;

-- 1. Get customer names and product names for all orders
select c.name , o.product_name
from customers c
inner join  orders o 
ON c.customer_id = o.customer_id;

-- 2. Find customers who placed orders with amount greater than 20000
select c.name,o.product_name
from customers c
inner join orders o
ON c.customer_id = o.customer_id
where o.amount > 20000;


-- Get customer name, city, and product name where city is 'Hyderabad'
select c.name, c.city , o.product_name 
from customers c
inner join orders o
ON c.customer_id = o.customer_id
where c.city = 'hyderabad';

-- Find all orders where product name starts with 'S' and amount is greater than 10000
select c.name , o.product_name , o.amount
from customers c 
inner join orders o
ON c.customer_id = o.customer_id
where o.product_name like 's%' and o.amount > 10000;

-- 5. Get customers who ordered products between amount 10000 and 50000
select DISTINCT c.name 
from customers c
inner join orders o
ON c.customer_id = o.customer_id
where o.amount between 10000 and 50000;

-- Find customer names who ordered either 'Laptop' or 'Mobile'
SELECT DISTINCT c.name 
from customers c
inner join orders o 
ON c.customer_id = o.customer_id
where o.product_name  IN  ('laptop' or 'mobile');

-- 7. Get top 5 highest order amounts with customer names
SELECT  c.name , o.amount
from customers c 
inner join orders o 
On c.customer_id = o.customer_id
order by o.amount DESC
LIMIT 5;

-- 8. Skip first 5 highest orders and get next 5 records with customer name and amount
SELECT c.name, o.amount
from customers c
inner join orders o 
ON c.customer_id = o.customer_id 
order by o.amount DESC 
LIMIT 5 OFFSET 5;


-- 9. Find customers whose name starts with 'A' and who placed orders greater than 30000
select c.name , o.amount 
from customers c
inner join orders o 
ON c.customer_id = o.customer_id
where c.name like 'A%' and o.amount > 30000;

-- 10. Advanced Query

-- Conditions:

-- City is Delhi or Mumbai
-- Amount > 20000
-- Product name contains 'Pro'
-- Skip first 2 records
-- Show next 3 records



SELECT c.name,c.city,o.product_name,o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city IN ('Delhi', 'Mumbai') AND o.amount > 20000 AND o.product_name LIKE '%Pro%'
ORDER BY o.amount DESC
LIMIT 3 OFFSET 2;



