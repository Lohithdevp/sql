CREATE DATABASE school;

USE school;


CREATE TABLE  course(
cid INT,
cname VARCHAR(50)
);

INSERT INTO course(cid,cname)
VALUES
(1,"sql"),
(2,"python");


select * from course;

show tables;  


select cid from course;




CREATE DATABASE instagram;

USE instagram;

CREATE TABLE IF NOT EXISTS users(
userid int primary key,
username varchar(50),
email varchar(50)
);


CREATE TABLE if not exists posts(
postid int primary key,
userid int,
caption varchar(50)
);

INSERT INTO users(userid,username,email)
values
(1,"loki","reddy"),
(2,"lohith","lohithhh");



INSERT INTO posts(postid,userid,caption)
values
(200,500,"hi"),
(201,503,"bye");


select * from users;

select * from posts;


select * from instagram;

drop database instagram;


drop database school;















CREATE DATABASE college;

USE college;

CREATE TABLE student(
phonenb int unique
);

insert into student(phonenb)
values
(123),
(456),
(1234);



select * from student;   


create table student1(

);

drop database college;











\








CREATE DATABASE xyz;

use xyz;

CREATE TABLE employee(
id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
department VARCHAR(50),
city VARCHAR(50),
salary INT);




INSERT INTO employee(id,name,age,department,city,salary)
VALUES
(1,"rahul", 25 ,"IT","Mumbai", 1500),

(2,"afsara", 26 ,"HR" ,"Pune", 2000),

(3,"abhimanyu", 27 ,"IT","Mumbai", 2500),

(4,"aditya", 25 ,"Marketing","Surat", 2400),

(5,"raj", 24,"Finance","Indore", 1500);


select * from employee;

set sql_safe_updates=0;

UPDATE employee

set age = 40

where age = 26;


DELETE FROM employee

WHERE age = 40;



ALTER TABLE employee

ADD LUNCH varchar(50);


ALTER TABLE employee

DROP COLUMN lunch;


select distinct age
from employee;




truncate table employee;


drop database xyz;   





create database company;

use company; 


CREATE TABLE employee(
name varchar(50),
age int,
city varchar(50)
);


INSERT INTO employee(name,age,city)
VALUES
("loki",10,"nellore"),
("reddy",12,"ap"),
("plr",13,"nlr");


select * from workers;   




update employee

set age = 38

where age = 12;

set sql_safe_updates = 0;  


delete from employee

where name = "plr"; 



ALTER TABLE employee

add married varchar(20);


ALTER TABLE employee

DROP COLUMN married;  


insert into employee(age)
values
("four"),
("eleven"),
("twenty");



ALTER TABLE employee

modify age varchar(50);


ALTER TABLE employee

change name peru varchar(50);


RENAME TABLE employee to workers;




CREATE DATABASE company_db;
USE company_db;


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 18),
    department VARCHAR(50),
    city VARCHAR(50),
    salary INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE
);


INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');  

INSERT INTO employees VALUES
(1, 'Rahul', 25, 'IT', 'Mumbai', 3000),
(2, 'Afsara', 26, 'HR', 'Pune', 2000),
(3, 'Abhimanyu', 27, 'IT', 'Mumbai', 4000),
(4, 'Aditya', 24, 'Marketing', 'Surat', 2500),
(5, 'Raj', 23, 'Finance', 'Indore', 1500),
(6, 'Sneha', 28, 'IT', 'Bangalore', 5000);


SELECT department ,max(salary) AS max_salary
FROM employees
GROUP BY department
HAVING max_salary > 3000;   

SELECT COUNT(NAME) FROM employees;

SELECT SUM(SALARY) FROM employees;


SELECT AVG(SALARY) FROM employees; 

SELECT MIN(SALARY) FROM employees; 

SELECT MAX(SALARY) FROM employees; 


SELECT 
COUNT(name) as toatl_emp,
SUM(salary) as total_salary,
MAX(salarY) as max_salary,
MIN(salary) as min_salary,
AVG(salary) as avg_salary

FROM employees;





SELECT * FROM employees

WHERE CITY = 'PUNE';



SELECT * FROM employees

LIMIT 3;


SELECT * FROM employees

WHERE DEPARTMENT = 'IT'

ORDER BY NAME 

LIMIT 2; 






SELECT * FROM employees;

SELECT * FROM departments;


SELECT NAME FROM employees;



SELECT name,salary FROM employees;


SELECT DISTINCT CITY FROM employees;  


SELECT * FROM employees

WHERE SALARY > 3000;


SELECT * FROM employees

WHERE age <= 25;  

SELECT * FROM employees

WHERE SALARY <> 3000;



SELECT * FROM employees

WHERE DEPARTMENT = "IT" AND SALARY > 3000;  


SELECT * FROM employees

WHERE DEPARTMENT = "NON IT" OR  SALARY > 3000;  


SELECT * FROM employees

WHERE SALARY BETWEEN 1000 AND 3000;  


SELECT * FROM employees

WHERE DEPARTMENT IN ("IT"); 


SELECT * FROM employees

WHERE DEPARTMENT IS NULL;  


SELECT * FROM employees

WHERE DEPARTMENT NOT IN ("NON IT");  



SELECT * FROM employees

WHERE DEPARTMENT LIKE '%T_';  








































-- Step 1: Building the Warehouse
CREATE DATABASE Global_Retail_Hub;
USE Global_Retail_Hub;

-- Step 2: Creating the Inventory Aisle
CREATE TABLE Product_Inventory (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10, 2),
    StockCount INT
);

-- Step 3: Stocking the Items
INSERT INTO Product_Inventory (ProductID, ProductName, Price, StockCount)
VALUES 
(101, 'Running Shoes - Alpha', 120.50, 45),
(102, 'Gym Bag - Pro', 45.00, 120),
(103, 'Wireless Headphones', 199.99, 15);

-- Step 4: Verification
SELECT * FROM Product_Inventory;




























-- Step 1: Create a Dedicated Workspace

CREATE DATABASE ecommerce_case_study;
USE ecommerce_case_study;

-- Step 2: Design a Realistic Table

CREATE TABLE customer_orders (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    order_amount INT,
    order_status VARCHAR(20),
    discount INT
);


-- Step 3: Insert Imperfect (Realistic) Data

INSERT INTO customer_orders VALUES
(1, 'Ravi', 5000, 'Completed', NULL),
(2, 'Priya', 7000, 'Pending', 500),
(3, 'Arun', 12000, 'Completed', NULL),
(4, 'Sneha', 3000, 'Completed', 200),
(5, 'Kiran', 15000, 'Completed', NULL),
(6, 'Meena', 8000, 'Cancelled', NULL);


-- Step 4: Clean & Filter Data (WHERE + Logical Ops)

SELECT *
FROM customer_orders
WHERE order_status = 'Completed';

-- Step 5: Derive Business Value (Arithmetic + NULL Handling)

SELECT 
    name,
    order_amount,
    order_amount - IFNULL(discount, 0) AS final_amount
FROM customer_orders;


-- Step 6:Extract Insights (ORDER BY + LIMIT)

SELECT name, order_amount
FROM customer_orders
WHERE order_status = 'Completed'
ORDER BY order_amount DESC
LIMIT 5







-- STEP 1: Create Database 

CREATE DATABASE food_delivery_analysis;

USE food_delivery_analysis;


-- STEP 2: Create Tables

-- Customers

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

-- Restaurants

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);


-- Riders

CREATE TABLE riders (
    rider_id INT PRIMARY KEY,
    name VARCHAR(100),
    join_date DATE
);


-- Orders

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_time DATETIME,
    delivery_time DATETIME,
    order_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);



-- Deliveries

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    rider_id INT,
    pickup_time DATETIME,
    drop_time DATETIME,
    distance_km DECIMAL(5,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES riders(rider_id)
);



-- Reviews

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    order_id INT,
    rating INT,
    feedback TEXT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);




-- STEP 3: Insert Sample Data


-- Customers

INSERT INTO customers VALUES
(1, 'Amit', 'Bangalore', '2024-01-10'),
(2, 'Priya', 'Hyderabad', '2024-02-15'),
(3, 'Rahul', 'Mumbai', '2024-03-01'),
(4, 'Sneha', 'Delhi', '2024-03-20'),
(5, 'Kiran', 'Chennai', '2024-04-05');


-- Restaurants 
INSERT INTO restaurants VALUES
(101, 'Spicy Hub', 'Bangalore', 4.2),
(102, 'Pizza Palace', 'Hyderabad', 4.5),
(103, 'Healthy Bites', 'Mumbai', 4.0);


-- Riders

INSERT INTO riders VALUES
(201, 'Ravi', '2023-06-01'),
(202, 'Suresh', '2023-07-15'),
(203, 'Imran', '2023-08-10');

-- Orders

INSERT INTO orders VALUES
(1001, 1, 101, '2024-05-01 12:00:00', '2024-05-01 12:35:00', 250, 'Delivered'),
(1002, 2, 102, '2024-05-01 13:00:00', '2024-05-01 14:00:00', 400, 'Delivered'),
(1003, 3, 103, '2024-05-01 14:00:00', '2024-05-01 15:10:00', 300, 'Delivered'),
(1004, 4, 101, '2024-05-01 19:00:00', '2024-05-01 20:10:00', 500, 'Delivered'),
(1005, 5, 102, '2024-05-01 20:00:00', '2024-05-01 21:30:00', 600, 'Delivered');


-- Deliveries

INSERT INTO deliveries VALUES
(301, 1001, 201, '2024-05-01 12:10:00', '2024-05-01 12:35:00', 5.2),
(302, 1002, 202, '2024-05-01 13:10:00', '2024-05-01 14:00:00', 7.5),
(303, 1003, 203, '2024-05-01 14:10:00', '2024-05-01 15:10:00', 6.0),
(304, 1004, 201, '2024-05-01 19:10:00', '2024-05-01 20:10:00', 8.1),
(305, 1005, 202, '2024-05-01 20:10:00', '2024-05-01 21:30:00', 10.2);


-- Reviews

INSERT INTO reviews VALUES
(401, 1001, 5, 'Great'),
(402, 1002, 4, 'Good'),
(403, 1003, 3, 'Okay'),
(404, 1004, 2, 'Late delivery'),
(405, 1005, 1, 'Very late');



  
-- STEP 4: SOLVE THE PROBLEM (REAL ANALYSIS)

-- Find Late Deliveries

SELECT 
    order_id,
    TIMESTAMPDIFF(MINUTE, order_time, delivery_time) AS delivery_time
FROM orders
WHERE TIMESTAMPDIFF(MINUTE, order_time, delivery_time) > 45;
 
 
-- Which Restaurant Causes Most Delay

SELECT 
    r.restaurant_name,
    AVG(TIMESTAMPDIFF(MINUTE, o.order_time, o.delivery_time)) AS avg_time
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY avg_time DESC; 

-- Rider Performance

SELECT 
    rd.name,
    COUNT(*) AS deliveries,
    AVG(d.distance_km) AS avg_distance
FROM deliveries d
JOIN riders rd ON d.rider_id = rd.rider_id
GROUP BY rd.name; 


-- Does Delay Affect Rating?

SELECT 
    CASE 
        WHEN TIMESTAMPDIFF(MINUTE, o.order_time, o.delivery_time) <= 30 THEN 'Fast'
        WHEN TIMESTAMPDIFF(MINUTE, o.order_time, o.delivery_time) <= 45 THEN 'Moderate'
        ELSE 'Late'
    END AS category,
    AVG(r.rating) AS avg_rating
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
GROUP BY category;  


-- Peak Delay Time

SELECT 
    HOUR(order_time) AS hour,
    AVG(TIMESTAMPDIFF(MINUTE, order_time, delivery_time)) AS avg_delay
FROM orders
GROUP BY hour
ORDER BY avg_delay DESC;
 
 
 
--   Revenue Loss

SELECT 
    SUM(order_amount) AS revenue_lost
FROM orders
WHERE TIMESTAMPDIFF(MINUTE, order_time, delivery_time) > 45;













drop database global_retail_hub;















CREATE DATABASE sql_practice;
USE sql_practice;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO customers VALUES
(1, 'Loki', 'Bangalore'),
(2, 'Rahul', 'Delhi'),
(3, 'Anjali', 'Mumbai'),
(4, 'Sneha', 'Bangalore'),
(5, 'Arjun', 'Chennai');

INSERT INTO orders VALUES
(101, 1, 500, '2024-01-10'),
(102, 1, 700, '2024-01-15'),
(103, 2, 300, '2024-02-10'),
(104, 3, 1000, '2024-02-12'),
(105, 3, 1500, '2024-03-01'),
(106, 4, 200, '2024-03-05'),
(107, 5, 800, '2024-03-10'),
(108, 5, 1200, '2024-03-15'),
(109, 2, 400, '2024-03-20');



-- 1. Total number of orders

SELECT COUNT(order_id) FROM orders; 


-- 2.Total revenue generated 

SELECT SUM(amount) FROM orders;


-- 3.Average order amount


SELECT AVG(amount) FROM orders;

-- 4.Maximum order amount 

SELECT MAX(amount) FROM orders;

-- 5.Minimum order amount

SELECT MIN(amount) FROM orders; 




-- 6.Total amount spent by each customer

SELECT c.customer_id,c.name,sum(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name;


-- 7.Number of orders per customer


SELECT c.customer_id,c.name,count(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name;



-- 8.Average order value per customer

SELECT c.customer_id,c.name,AVG(o.amount) AS avg_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name;



-- 9.Total revenue generated in each city


SELECT c.city,SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;



-- 10.Find the highest spending customer



SELECT c.customer_id,c.name,sum(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_amount DESC
LIMIT 1;  



-- 11.Customers who spent more than 1500

SELECT c.customer_id,c.name,sum(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING total_amount > 1500;



-- 12.Customers with more than 1 order

SELECT c.customer_id,c.name,count(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING total_orders > 1;


-- 13.Cities with total revenue greater than 2000 

SELECT c.city,SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING total_revenue > 2000;  


-- 14.Customers whose average order value is above 700

SELECT c.customer_id,c.name,AVG(o.amount) AS avg_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING avg_amount > 700;  


-- 15.Find top 2 customers based on total spending


SELECT distinct(c.name),sum(o.amount) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_amount DESC
LIMIT 2;  


-- 16.Find the day with highest total sales. 

SELECT order_date,MAX(amount) AS max_amount
FROM orders
GROUP BY order_date
ORDER BY max_amount DESC
LIMIT 1;


-- 17.Find customers who never placed an order

SELECT c.name,c.customer_id
FROM customers c LEFT JOIN orders o 
ON c.customer_id=o.customer_id
WHERE o.order_id IS NULL; 


-- 18.Find percentage contribution of each customer to total revenue


SELECT 
    customer_id,
    SUM(amount) AS total_spent,
    (SUM(amount) / (SELECT SUM(amount) FROM orders)) * 100 AS percentage
FROM orders
GROUP BY customer_id; 


-- 19.Rank customers based on total spending



-- 20.Find customers whose total spending is above average total spending of all customers


SELECT 
    o.customer_id,
    SUM(o.amount) AS total_spending
FROM orders o
GROUP BY o.customer_id
HAVING total_spending > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(amount) AS total
        FROM orders
        GROUP BY customer_id
    ) t
);






SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(amount) AS revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;   



























CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;



CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);




CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50)
);  


CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(20),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
  
  
  
  
  INSERT INTO customers VALUES
(1, 'Loki', 'Bangalore', '2023-01-10'),
(2, 'Rahul', 'Delhi', '2023-02-15'),
(3, 'Anjali', 'Mumbai', '2023-03-20'),
(4, 'Sneha', 'Hyderabad', '2023-04-05'),
(5, 'Arjun', 'Chennai', '2023-05-25');


INSERT INTO orders VALUES
(101, 1, '2024-01-10', 'Delivered'),
(102, 1, '2024-02-12', 'Cancelled'),
(103, 2, '2024-02-15', 'Delivered'),
(104, 3, '2024-03-01', 'Delivered'),
(105, 4, '2024-03-05', 'Pending'),
(106, 5, '2024-03-10', 'Delivered'),
(107, 3, '2024-03-15', 'Delivered');  


INSERT INTO products VALUES
(1, 'iPhone', 'Electronics'),
(2, 'Shoes', 'Fashion'),
(3, 'Laptop', 'Electronics'),
(4, 'Watch', 'Accessories'),
(5, 'T-shirt', 'Fashion');
  
  
  
INSERT INTO order_items VALUES
(1, 101, 1, 1, 70000),
(2, 101, 4, 2, 2000),
(3, 103, 2, 3, 1500),
(4, 104, 3, 1, 60000),
(5, 106, 5, 4, 800),
(6, 107, 1, 1, 70000),
(7, 107, 2, 2, 1500);


INSERT INTO payments VALUES
(1, 101, 'UPI', 74000),
(2, 103, 'Card', 4500),
(3, 104, 'NetBanking', 60000),
(4, 106, 'UPI', 3200),
(5, 107, 'Card', 73000);





-- 1.Total revenue generated


SELECT 
sum(price) from order_items;

-- 
select count(*) from orders;


--

select count(*) from customers;

select p.category,sum(o.price) from order_items o
join products p
on o.product_id=p.product_id
group by p.category;





--
SELECT c.customer_id,c.customer_name,sum(od.price*od.quantity)
from customers c
join orders o
on c.customer_id=o.customer_id
join orders_details od
on o.order_id = od.order_id
group by c.customer_id,c.customer_name;


SELECT 
    c.customer_id,
    c.customer_name,
    SUM(od.price * od.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN orders_details od ON o.order_id = od.order_id  -- Changed 'c' to 'o' here
GROUP BY c.customer_id, c.customer_name
order by total_spent desc
limit 3;

SELECT 
    c.customer_id,
    c.name,
    SUM(oi.price * oi.quantity) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC
LIMIT 3;

--

SELECT
dateandtime(o.order %y-%m) as month, od.price*quantity as revenue
from orders o
join order_details od 
ON o.order_id=od.order_id
group by dateandtime(o.order %y-%m) as month;


--

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(od.price * od.quantity) AS revenue,
    SUM(SUM(od.price * od.quantity)) OVER (ORDER BY DATE_FORMAT(o.order_date, '%Y-%m')) AS running_revenue
FROM orders o
JOIN order_items od 
ON o.order_id = od.order_id
GROUP BY month;



-- Average order value per customer

SELECT
    c.customer_id,c.name,sum(od.price*od.quantity) / count(distinct o.order_id) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items od ON o.order_id = od.order_id
GROUP BY c.customer_id,c.name;




SELECT
    c.customer_id,
    c.name,
    ROUND(
        SUM(od.price * od.quantity) / NULLIF(COUNT(DISTINCT o.order_id), 0),
        2
    ) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.name;




SELECT
    c.customer_id,
    c.name,
    ROUND(
        SUM(oi.price * oi.quantity) / COUNT(DISTINCT o.order_id),
        2
    ) AS avg_order_value
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;



SELECT
    c.customer_id,
    c.name,
    SUM(oi.price * oi.quantity) / COUNT(DISTINCT o.order_id) AS avg_order_value
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;  


-- Most popular product (by quantity sold)

SELECT p.product_id,p.product_name,sum(oi.quantity) as total_quantity
FROM order_items oi
JOIN products P ON oi.product_id=p.product_id
GROUP BY p.product_id,p.product_name
ORDER BY total_quantity DESC
LIMIT 1;


-- Revenue per city


SELECT c.city, COALESCE(SUM(oi.price*oi.quantity),0) AS revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id 
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY revenue DESC;


-- 1. Customer lifetime value (CLV)
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.price * oi.quantity) AS clv
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name;


--  2. Cancelled vs Delivered orders count



SELECT 
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders;


SELECT 
    order_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status IN ('Cancelled', 'Delivered')
GROUP BY order_status;


-- 3. Revenue lost due to cancellations

SELECT o.order_status, sum(oi.price*oi.quantity) as revenue_lost
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_status
HAVING o.order_status IN ('cancelled')
ORDER BY revenue_lost DESC;


SELECT 
    o.order_status,
    SUM(oi.price * oi.quantity) AS revenue_lost
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Cancelled'
GROUP BY o.order_status;


SELECT 
    SUM(oi.price * oi.quantity) AS revenue_lost
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Cancelled';


-- 4. Repeat customers (placed more than 1 order)


SELECT
    c.customer_id,c.name,count(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING total_orders > 1
ORDER BY total_orders DESC;



SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 1;

-- 5. Top product category by revenue


SELECT P.category,SUM(oi.price*oi.quantity) as revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id=oi.product_id
GROUP BY P.category
ORDER BY revenue DESC
LIMIT 1;



-- 1. Customers who spent above average CLV



SELECT c.customer_id,c.name,SUM(oi.price*oi.quantity) AS clv
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id,c.name
HAVING SUM(oi.price*oi.quantity) AS clv > AVG(SUM(oi.price*oi.quantity)) AS clv
ORDER BY clv DESC;



SELECT 
    c.customer_id,
    c.name,
    SUM(oi.price * oi.quantity) AS clv
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
HAVING SUM(oi.price * oi.quantity) > (
    SELECT AVG(total_clv)
    FROM (
        SELECT 
            SUM(oi.price * oi.quantity) AS total_clv
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) t
)
ORDER BY clv DESC;  


-- 2. Rank customers based on spending


SELECT c.customer_id,c.name,
    Rank() over(sum(oi.price*oi.quantity as spendig  ORDER BY spending DESC) as rnk
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items o.order_id = oi.order_id
GROUP BY c.customer.id,c.name;
    



SELECT 
    customer_id,
    name,
    total_spending,
    RANK() OVER (ORDER BY total_spending DESC) AS rnk
FROM (
    SELECT 
        c.customer_id,
        c.name,
        SUM(oi.price * oi.quantity) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
) t;



3. Revenue contribution % per category



-- Revenue contribution % per category

SELECT category,sum(oi.price*oi.quantity),sum(oi.price*oi.quantity)/sum(sum(oi.price*oi.quantity))*100 as distribution
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY category
ORDER BY distribution;


SELECT 
    p.category,
    SUM(oi.price * oi.quantity) AS revenue,
    ROUND(
        SUM(oi.price * oi.quantity) * 100.0 /
        SUM(SUM(oi.price * oi.quantity)) OVER (),
        2
    ) AS percentage
FROM products p
LEFT JOIN order_items oi 
    ON p.product_id = oi.product_id
GROUP BY p.category;



-- 4. Find customers who only ordered once

SELECT c.customer_id,c.name,count(o.order_id) AS no_of_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING no_of_orders = 1
ORDER BY c.customer_id ;

-- 5. Find inactive customers (no orders in last 30 days)

SELECT 
    c.customer_id,
    c.name
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING MAX(o.order_date) < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
    OR MAX(o.order_date) IS NULL;



-- 6. Cohort analysis (group by signup month)


SELECT 
    DATE_FORMAT(signup_date, '%Y-%M') as month,
    COUNT(*) as total_customers
from customers
GROUP BY month
order by month;








-- 1. CREATE DATABASE


CREATE DATABASE food_delivery;

USE food_delivery;


-- 2. CREATE TABLES

-- Customers


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);


-- Restaurants

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);


-- Orders


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    delivery_time INT, -- minutes
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);


-- Order Items


CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);



-- 3. INSERT SAMPLE DATA

INSERT INTO customers VALUES
(1, 'Loki', 'Bangalore', '2023-01-10'),
(2, 'Rahul', 'Delhi', '2023-02-15'),
(3, 'Anjali', 'Mumbai', '2023-03-20'),
(4, 'Sneha', 'Hyderabad', '2023-04-05'),
(5, 'Arjun', 'Chennai', '2023-05-25');



INSERT INTO restaurants VALUES
(1, 'Dominos', 'Bangalore'),
(2, 'KFC', 'Delhi'),
(3, 'Burger King', 'Mumbai'),
(4, 'Pizza Hut', 'Hyderabad');


INSERT INTO orders VALUES
(101, 1, 1, '2024-03-01', 30, 'Delivered'),
(102, 1, 2, '2024-03-05', 45, 'Cancelled'),
(103, 2, 2, '2024-03-10', 25, 'Delivered'),
(104, 3, 3, '2024-03-15', 35, 'Delivered'),
(105, 4, 4, '2024-03-20', 50, 'Pending'),
(106, 5, 1, '2024-03-25', 20, 'Delivered'),
(107, 3, 1, '2024-03-28', 40, 'Delivered');



INSERT INTO order_items VALUES
(1, 101, 'Pizza', 'Fast Food', 500, 2),
(2, 101, 'Coke', 'Beverage', 100, 2),
(3, 103, 'Chicken', 'Fast Food', 300, 3),
(4, 104, 'Burger', 'Fast Food', 250, 2),
(5, 106, 'Pizza', 'Fast Food', 500, 1),
(6, 107, 'Pizza', 'Fast Food', 500, 2),
(7, 107, 'Fries', 'Fast Food', 150, 1);


-- Total revenue


SELECT 
    SUM(price*quantity)
FROM order_items;


-- 2. Total number of orders

SELECT
    COUNT(*)
FROM  orders;

-- 3. Revenue per city

SELECT
    c.city,SUM(oi.price*oi.quantity) AS revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY revenue;




-- 4. Most ordered category

SELECT
    oi.category,count(o.order_id) AS most_ordered
FROM order_items oi
LEFT JOIN orders o ON oi.order_id = o.order_id 
GROUP BY category
ORDER BY most_ordered DESC
LIMIT 1;


-- 1. Top 3 customers by spending


SELECT 
    c.customer_id,c.name,COALESCE(SUM(oi.price*oi.quantity),0) AS spending
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id,c.name
ORDER BY spending DESC
LIMIT 3;





-- 2. Average delivery time per restaurant

SELECT 
    r.restaurant_id,AVG(o.delivery_time) AS average_time
FROM restaurants r
JOIN orders o ON  r.restaurant_id=o.restaurant_id
GROUP BY r.restaurant_id
ORDER BY average_time ;


-- 3. Repeat customers

SELECT 
    c.customer_id,c.name,count(o.order_id) as total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
HAVING count(o.order_id) > 1
ORDER BY total_orders DESC;


-- 4. Monthly revenue trend

SELECT 
    DATE_FORMAT(o.order_date,'%Y-%m') AS month,COALESCE(SUM(oi.price*oi.quantity),0) AS revenue
FROM orders o
LEFT JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY month
ORDER BY month;


-- 1. Customer Lifetime Value (CLV)


SELECT
     c.customer_id,c.name,COALESCE(SUM(oi.price*oi.quantity),0) AS clv
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi  ON o.order_id = oi.order_id
GROUP BY c.customer_id ,c.name
ORDER BY clv DESC;


-- 2. Revenue lost due to cancellations

SELECT 
    SUM(oi.price*oi.quantity) AS revenue_lost 
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'cancelled'
ORDER BY revenue_lost;



-- 3. Most profitable restaurant

SELECT 
    r.restaurant_id,r.name,sum(oi.price*oi.quantity) AS profit
FROM restaurants r
JOIN orders o ON r.restaurant_id=o.restaurant_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY r.restaurant_id,r.name
ORDER BY profit DESC
LIMIT 1;


-- 4. Average order value per customer


SELECT 
    c.customer_id ,c.name ,ROUND(SUM(oi.price*oi.quantity) / COUNT(DISTINCT o.order_id),2) AS avg_amount
FROM customers c
 JOIN orders o ON c.customer_id = o.customer_id
 JOIN order_items oi  ON o.order_id = oi.order_id
 WHERE o.order_status = 'Delivered'
GROUP BY  c.customer_id ,c.name
ORDER BY avg_amount DESC;







-- 1. Rank customers based on spending


SELECT c.customer_id,c.name,COALESCE(SUM(oi.price*oi.quantity),0) AS spending,
DENSE_RANK() over(ORDER BY SUM(oi.price*oi.quantity) DESC) AS rnk
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id,c.name;


-- 2. Revenue contribution % per category

SELECT 
    oi.category ,ROUND(COALESCE(SUM(oi.price*oi.quantity),0)*100/(SELECT SUM(price*quantity) FROM order_items),2) AS revenue_contribution
FROM order_items oi 
GROUP BY oi.category
ORDER BY revenue_contribution DESC;

 -- 3. Customers above average CLV
 
 SELECT 
     c.customer_id,c.name,SUM(oi.price*oi.quantity) AS CLV
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id,c.name
HAVING SUM(oi.price*oi.quantity) > (SELECT AVG(total_clv)
    FROM (
        SELECT 
            SUM(oi.price * oi.quantity) AS total_clv
        FROM orders o
        JOIN order_items oi 
            ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) t
    )
ORDER BY CLV DESC;


-- 4. Find inactive customers (last 30 days)

SELECT 
    c.customer_id,
    c.name
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING MAX(o.order_date) < DATE_SUB(CURDATE(), INTERVAL 30 DAY)
    OR MAX(o.order_date) IS NULL; 
    
    
-- 1. Running total revenue (window function)

SELECT
     c.customer_id,c.name,COALESCE(SUM(oi.price*oi.quantity),0) AS clv,
     SUM(SUM(oi.price*oi.quantity)) OVER (order by (SUM(oi.price*oi.quantity) DESC) AS  total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi  ON o.order_id = oi.order_id
GROUP BY c.customer_id ,c.name
ORDER BY clv DESC;

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.price * oi.quantity) AS revenue,
    SUM(SUM(oi.price * oi.quantity)) OVER (
        ORDER BY DATE_FORMAT(o.order_date, '%Y-%m')
    ) AS running_total
FROM orders o
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY month;


-- 2. First vs repeat order revenue


 
 
 SELECT 
    purchase_type,
    SUM(price * quantity) AS revenue
FROM (
    SELECT 
        o.order_id,
        o.customer_id,
        oi.price,
        oi.quantity,
        CASE 
            WHEN ROW_NUMBER() OVER (
                PARTITION BY o.customer_id 
                ORDER BY o.order_date
            ) = 1 THEN 'First Purchase'
            ELSE 'Repeat Purchase'
        END AS purchase_type
    FROM orders o
    JOIN order_items oi 
        ON o.order_id = oi.order_id
) t
GROUP BY purchase_type;


-- 3. Customer retention analysis (cohort) 


SELECT 
    DATE_FORMAT(c.signup_date, '%Y-%m') AS cohort_month,
    CASE 
        WHEN o.order_date IS NULL THEN 'no activity'
        ELSE TIMESTAMPDIFF(MONTH, c.signup_date, o.order_date)
    END AS month_number,
    COUNT(DISTINCT c.customer_id) AS users
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;


SELECT DATE_FORMAT (o.order_date ,'%y-%m') AS cohort_month,
TIMESTAMPDIFF(month,c.signup_date,o.order_date) AS month_number,
COUNT(distinct c.customer_id) AS active_users
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY cohort_month, month_number

ORDER BY cohort_month, month_number;



-- 4. Delivery performance classification:


SELECT *,
    CASE
        WHEN delivery_time <= 30 THEN 'FAST'
        WHEN delivery_time between 30 and 45 THEN 'MEdium'
        WHEN delivery_time > 45 THEN 'slow'
	END AS t
FROM orders
WHERE order_status = 'delivered';




-- DATABASE CREATION

CREATE DATABASE fintech_analysis;

USE fintech_analysis;


-- TABLES CREATION

-- Customers Table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

-- Transactions Table

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    transaction_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

 -- Loans Table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    loan_amount DECIMAL(10,2),
    loan_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


-- INSERTING SAMPLE DATA



INSERT INTO customers VALUES
(1, 'Amit', 'Mumbai', '2023-01-10'),
(2, 'Riya', 'Delhi', '2023-03-15'),
(3, 'Karan', 'Bangalore', '2023-05-20'),
(4, 'Sneha', 'Hyderabad', '2023-07-01'),
(5, 'Arjun', 'Chennai', '2023-08-12');

INSERT INTO transactions VALUES
(101, 1, 20000, '2024-03-01', 'Success'),
(102, 1, 35000, '2024-03-10', 'Success'),
(103, 2, 15000, '2024-02-15', 'Success'),
(104, 3, 5000, '2023-12-01', 'Failed'),
(105, 3, 8000, '2024-01-10', 'Success'),
(106, 4, 12000, '2023-10-01', 'Success');


INSERT INTO loans VALUES
(201, 1, 50000, 'Paid'),
(202, 1, 30000, 'Default'),
(203, 2, 20000, 'Paid'),
(204, 3, 15000, 'Default'),
(205, 3, 10000, 'Default'),
(206, 5, 25000, 'Pending');

 
 
 
 SELECT 
    c.customer_id,
    c.name,

    -- Total Spending
    COALESCE(SUM(CASE 
        WHEN t.status = 'Success' THEN t.amount 
        ELSE 0 
    END), 0) AS total_spent,

    -- Loan Metrics
    COUNT(l.loan_id) AS total_loans,

    SUM(CASE 
        WHEN l.loan_status = 'Default' THEN 1 
        ELSE 0 
    END) AS default_count,

    -- Last Transaction
    MAX(t.transaction_date) AS last_transaction,

    -- Customer Segment
    CASE 
        WHEN SUM(CASE WHEN t.status = 'Success' THEN t.amount ELSE 0 END) > 50000 
            THEN 'High Value'
        WHEN SUM(CASE WHEN t.status = 'Success' THEN t.amount ELSE 0 END) BETWEEN 20000 AND 50000 
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,

    -- Risk Level
    CASE 
        WHEN SUM(CASE WHEN l.loan_status = 'Default' THEN 1 ELSE 0 END) >= 2 
            THEN 'High Risk'
        WHEN SUM(CASE WHEN l.loan_status = 'Default' THEN 1 ELSE 0 END) = 1 
            THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_level,

    -- Activity Status
    CASE 
        WHEN MAX(t.transaction_date) >= CURRENT_DATE - INTERVAL 30 DAY 
            THEN 'Active'
        WHEN MAX(t.transaction_date) >= CURRENT_DATE - INTERVAL 90 DAY 
            THEN 'At Risk'
        ELSE 'Inactive'
    END AS activity_status

FROM customers c
LEFT JOIN transactions t
    ON c.customer_id = t.customer_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id

GROUP BY c.customer_id, c.name;




SELECT CUR_DATE();
 
SELECT CURRENT_TIME();


SELECT CURRENT_TIMESTAMP();

2026-04-13 17:25:54

SELECT WEEKDAY(CURRENT_TIMESTAMP());


SELECT MONTH(CURRENT_TIMESTAMP());

SELECT YEAR(CURRENT_TIMESTAMP());

 
SELECT DAY(CURRENT_TIMESTAMP()); 


SELECT EXTRACT(MINUTE_MICROSECOND FROM CURRENT_TIMESTAMP());


SELECT DAYNAME(CURRENT_TIMESTAMP());










SELECT NOW();


 SELECT CAST('2026-04-13' AS DATE);








-- Current Date & Time

SELECT NOW(),CURRENT_TIMESTAMP(),CURDATE(),CURRENT_DATE(),CURTIME(),CURRENT_TIME();



SELECT 
    -- Current Date & Time
    NOW() AS current_datetime,
    CURDATE() AS current_date,
    CURTIME() AS current_time,

    -- Date Extraction
    YEAR('2026-04-13') AS year_val,
    MONTH('2026-04-13') AS month_val,
    DAY('2026-04-13') AS day_val,
    HOUR('2026-04-13 10:30:45') AS hour_val,
    MINUTE('2026-04-13 10:30:45') AS minute_val,
    SECOND('2026-04-13 10:30:45') AS second_val,

    -- Date Formatting
    DATE_FORMAT('2026-04-13', '%d-%m-%Y') AS formatted_date,
    TIME_FORMAT('10:30:45', '%H:%i:%s') AS formatted_time,

    -- Date Arithmetic
    DATE_ADD('2026-04-13', INTERVAL 5 DAY) AS add_days,
    DATE_SUB('2026-04-13', INTERVAL 2 MONTH) AS sub_months,
    ADDDATE('2026-04-13', INTERVAL 10 DAY) AS adddate_example,
    SUBDATE('2026-04-13', INTERVAL 1 YEAR) AS subdate_example,
    ADDTIME('10:30:00', '02:00:00') AS addtime_example,
    SUBTIME('10:30:00', '01:15:00') AS subtime_example,

    -- Date Difference
    DATEDIFF('2026-04-13', '2026-04-01') AS days_diff,
    TIMESTAMPDIFF(DAY, '2026-04-01', '2026-04-13') AS timestamp_diff,
    TIMEDIFF('10:30:00', '08:15:00') AS time_diff,

    -- Date Information
    DAYNAME('2026-04-13') AS day_name,
    MONTHNAME('2026-04-13') AS month_name,
    DAYOFWEEK('2026-04-13') AS day_of_week,
    DAYOFMONTH('2026-04-13') AS day_of_month,
    DAYOFYEAR('2026-04-13') AS day_of_year,
    WEEK('2026-04-13') AS week_number,
    WEEKDAY('2026-04-13') AS weekday_number,
    QUARTER('2026-04-13') AS quarter_val,

    -- Conversion Functions
    STR_TO_DATE('13-04-2026', '%d-%m-%Y') AS string_to_date,
    CAST('2026-04-13 10:30:00' AS DATE) AS cast_to_date,
    CAST('2026-04-13' AS DATETIME) AS cast_to_datetime,

    -- Utility Functions
    LAST_DAY('2026-04-13') AS last_day,
    MAKEDATE(2026, 100) AS make_date,
    MAKETIME(10, 30, 45) AS make_time,
    SEC_TO_TIME(3600) AS seconds_to_time,
    TIME_TO_SEC('01:00:00') AS time_to_seconds;





SELECT 
    -- Current Date & Time
    NOW() AS current_datetime,
    CURDATE() AS current_date,
    CURTIME() AS current_time,

    -- Date Extraction
    YEAR('2026-04-13') AS year_val,
    MONTH('2026-04-13') AS month_val,
    DAY('2026-04-13') AS day_val,
    HOUR('2026-04-13 10:30:45') AS hour_val,
    MINUTE('2026-04-13 10:30:45') AS minute_val,
    SECOND('2026-04-13 10:30:45') AS second_val,

    -- Date Formatting
    DATE_FORMAT('2026-04-13', '%d-%m-%Y') AS formatted_date,
    TIME_FORMAT('10:30:45', '%H:%i:%s') AS formatted_time,

    -- Date Arithmetic
    DATE_ADD('2026-04-13', INTERVAL 5 DAY) AS add_days,
    DATE_SUB('2026-04-13', INTERVAL 2 MONTH) AS sub_months,
    ADDDATE('2026-04-13', INTERVAL 10 DAY) AS adddate_example,
    SUBDATE('2026-04-13', INTERVAL 1 YEAR) AS subdate_example,
    ADDTIME('2026-04-13 10:30:00', '02:00:00') AS addtime_example,
    SUBTIME('2026-04-13 10:30:00', '01:15:00') AS subtime_example,

    -- Date Difference
    DATEDIFF('2026-04-13', '2026-04-01') AS days_diff,
    TIMESTAMPDIFF(DAY, '2026-04-01', '2026-04-13') AS timestamp_diff,
    TIMEDIFF('10:30:00', '08:15:00') AS time_diff,

    -- Date Information
    DAYNAME('2026-04-13') AS day_name,
    MONTHNAME('2026-04-13') AS month_name,
    DAYOFWEEK('2026-04-13') AS day_of_week,
    DAYOFMONTH('2026-04-13') AS day_of_month,
    DAYOFYEAR('2026-04-13') AS day_of_year,
    WEEK('2026-04-13') AS week_number,
    WEEKDAY('2026-04-13') AS weekday_number,
    QUARTER('2026-04-13') AS quarter_val,

    -- Conversion Functions
    STR_TO_DATE('13-04-2026', '%d-%m-%Y') AS string_to_date,
    CAST('2026-04-13 10:30:00' AS DATE) AS cast_to_date,
    CAST('2026-04-13 10:30:00' AS DATETIME) AS cast_to_datetime,

    -- Utility Functions
    LAST_DAY('2026-04-13') AS last_day,
    MAKEDATE(2026, 100) AS make_date,
    MAKETIME(10, 30, 45) AS make_time,
    SEC_TO_TIME(3600) AS seconds_to_time,
    TIME_TO_SEC('01:00:00') AS time_to_seconds;






SELECT CURRENT_TIMESTAMP();

SELECT CURRENT_TIME();


SELECT CURRENT_DATE();

SELECT CUR_TIME();


SELECT YEAR(CURRENT_TIMESTAMP());


SELECT MONTH(CURRENT_TIMESTAMP());


SELECT DAY(CURRENT_TIMESTAMP());


SELECT HOUR(CURRENT_TIMESTAMP());


SELECT MINUTE(CURRENT_TIMESTAMP());


SELECT SECOND(CURRENT_TIMESTAMP());  


SELECT EXTRACT( DAY FROM CURRENT_TIMESTAMP());





SELECT 
    NOW() AS current_datetime,
    CURDATE() AS current_date,
    CURTIME() AS current_time,

    YEAR('2026-04-13') AS year_val,
    MONTH('2026-04-13') AS month_val,
    DAY('2026-04-13') AS day_val,
    HOUR('2026-04-13 10:30:45') AS hour_val,
    MINUTE('2026-04-13 10:30:45') AS minute_val,
    SECOND('2026-04-13 10:30:45') AS second_val,

    DATE_FORMAT('2026-04-13', '%d-%m-%Y') AS formatted_date,
    TIME_FORMAT(CAST('10:30:45' AS TIME), '%H:%i:%s') AS formatted_time,

    DATE_ADD('2026-04-13', INTERVAL 5 DAY) AS add_days,
    DATE_SUB('2026-04-13', INTERVAL 2 MONTH) AS sub_months,
    ADDDATE('2026-04-13', INTERVAL 10 DAY) AS adddate_example,
    SUBDATE('2026-04-13', INTERVAL 1 YEAR) AS subdate_example,
    ADDTIME('2026-04-13 10:30:00', '02:00:00') AS addtime_example,
    SUBTIME('2026-04-13 10:30:00', '01:15:00') AS subtime_example,

    DATEDIFF('2026-04-13', '2026-04-01') AS days_diff,
    TIMESTAMPDIFF(DAY, DATE('2026-04-01'), DATE('2026-04-13')) AS timestamp_diff,
    TIMEDIFF('10:30:00', '08:15:00') AS time_diff,

    DAYNAME('2026-04-13') AS day_name,
    MONTHNAME('2026-04-13') AS month_name,
    DAYOFWEEK('2026-04-13') AS day_of_week,
    DAYOFMONTH('2026-04-13') AS day_of_month,
    DAYOFYEAR('2026-04-13') AS day_of_year,
    WEEK('2026-04-13') AS week_number,
    WEEKDAY('2026-04-13') AS weekday_number,
    QUARTER('2026-04-13') AS quarter_val,

    STR_TO_DATE('13-04-2026', '%d-%m-%Y') AS string_to_date,
    CAST('2026-04-13 10:30:00' AS DATE) AS cast_to_date,
    CAST('2026-04-13 10:30:00' AS DATETIME) AS cast_to_datetime,

    LAST_DAY('2026-04-13') AS last_day,
    MAKEDATE(2026, 100) AS make_date,
    MAKETIME(10, 30, 45) AS make_time,
    SEC_TO_TIME(3600) AS seconds_to_time,
    TIME_TO_SEC('01:00:00') AS time_to_seconds;




CREATE DATABASE company_analysis;


USE company_analysis;



CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    performance_score INT,
    joining_date DATE
);


INSERT INTO employees VALUES
(1, 'Amit', 'Sales', 90000, 85, '2022-01-10'),
(2, 'Ravi', 'Sales', 85000, 80, '2021-03-15'),
(3, 'Neha', 'Sales', 95000, 90, '2020-07-20'),
(4, 'Priya', 'HR', 70000, 75, '2021-06-25'),
(5, 'Karan', 'HR', 72000, 78, '2022-09-12'),
(6, 'Anjali', 'HR', 68000, 70, '2020-11-30'),
(7, 'Vikram', 'IT', 120000, 92, '2019-05-18'),
(8, 'Sneha', 'IT', 115000, 88, '2021-02-22'),
(9, 'Arjun', 'IT', 110000, 85, '2022-04-10');



-- 1. Rank employees within each department

SELECT 
    emp_name,
    department,
    salary,
    RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rank_in_dept
FROM employees;


-- 2. Find top performer in each department

SELECT *
FROM (
    SELECT *,
           RANK() OVER (PARTITION BY department ORDER BY performance_score DESC) AS rnk
    FROM employees
) t
WHERE rnk = 1;


-- 3. Compare employee salary with department average

SELECT 
    emp_name,
    department,
    salary,
    AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary
FROM employees;


-- 4. Running total of salaries (company expense trend)

SELECT 
    emp_name,
    salary,
    SUM(salary) OVER (ORDER BY emp_id) AS running_total
FROM employees;


-- 5.Find highest salary in each department

SELECT 
    emp_name,
    department,
    salary,
    FIRST_VALUE(salary) OVER (
        PARTITION BY department 
        ORDER BY salary DESC
    ) AS highest_salary
FROM employees;


-- 6. Find lowest salary using LAST_VALUE

SELECT 
    emp_name,
    department,
    salary,
    LAST_VALUE(salary) OVER (
        PARTITION BY department 
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS lowest_salary
FROM employees;


-- 7. Find second highest salary (NTH_VALUE)

SELECT 
    emp_name,
    department,
    salary,
    NTH_VALUE(salary, 2) OVER (
        PARTITION BY department 
        ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS second_highest
FROM employees;


-- 8.Divide employees into salary groups (NTILE)

SELECT 
    emp_name,
    salary,
    NTILE(3) OVER (ORDER BY salary DESC) AS salary_group
FROM employees;


-- 9.Salary distribution (CUME_DIST)

SELECT 
    emp_name,
    salary,
    CUME_DIST() OVER (ORDER BY salary DESC) AS salary_percentile
FROM employees;


-- 10.Relative ranking (PERCENT_RANK)


SELECT 
    emp_name,
    salary,
    PERCENT_RANK() OVER (ORDER BY salary DESC) AS rank_position
FROM employees;
















-- PROJECT: “Speed Up an E-commerce Database using Indexes”

CREATE DATABASE ecommerce_index_demo;
USE ecommerce_index_demo;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    order_date DATE
);



INSERT INTO orders (customer_id, product_name, category, price, order_date)
VALUES
(101, 'iPhone 15', 'Electronics', 80000, '2025-01-01'),
(102, 'Samsung TV', 'Electronics', 50000, '2025-01-02'),
(103, 'Nike Shoes', 'Fashion', 7000, '2025-01-03'),
(101, 'Laptop', 'Electronics', 90000, '2025-01-04'),
(104, 'T-shirt', 'Fashion', 1000, '2025-01-05');


--  Run a Slow Query (Without Index)

SELECT * 
FROM orders
WHERE customer_id = 101;



EXPLAIN SELECT * 
FROM orders
WHERE customer_id = 101;









CREATE INDEX idx_customer_id
ON orders(customer_id);

SELECT * 
FROM orders
WHERE customer_id = 101;


EXPLAIN SELECT * 
FROM orders
WHERE customer_id = 101;  












