CREATE DATABASE practise;

USE practise;

-- ============ EMP ============
CREATE TABLE departments (dept_id INT PRIMARY KEY, dept_name VARCHAR(30), location VARCHAR(30));
INSERT INTO departments VALUES (10,'Engineering','Pune'),(20,'Sales','Mumbai'),(30,'HR','Nagpur'),
 (40,'Finance','Pune'),(50,'Marketing','Delhi');
CREATE TABLE employees (emp_id INT PRIMARY KEY, name VARCHAR(30), salary INT, dept_id INT,
  manager_id INT, hire_date DATE, city VARCHAR(30));
INSERT INTO employees VALUES
 (1,'Asha',150000,10,NULL,'2015-03-01','Pune'),   (2,'Ravi',120000,10,1,'2016-07-15','Pune'),
 (3,'Neha',120000,10,1,'2018-01-10','Mumbai'),    (4,'Karan',90000,20,1,'2017-05-20','Mumbai'),
 (5,'Priya',95000,20,4,'2019-09-01','Delhi'),     (6,'Aman',60000,30,1,'2020-02-11','Nagpur'),
 (7,'Sara',65000,30,6,'2021-06-30','Nagpur'),     (8,'Vikram',130000,40,1,'2014-11-05','Pune'),
 (9,'Meera',70000,40,8,'2022-03-14','Pune'),      (10,'Rohit',50000,NULL,6,'2023-01-09','Delhi'),
 (11,'Tina',125000,10,2,'2020-12-01','Pune'),     (12,'Uday',95000,20,4,'2021-08-18','Mumbai'),
 (13,'Zoya',85000,50,1,'2019-04-25','Delhi'),     (14,'Yash',85000,50,13,'2022-10-02','Delhi');
 
 -- ============ ECOM ============
CREATE TABLE customers (customer_id INT PRIMARY KEY, name VARCHAR(30), email VARCHAR(50),
  city VARCHAR(30), signup_date DATE);
INSERT INTO customers VALUES
 (1,'Anil','anil@x.com','Pune','2023-01-05'),(2,'Bina','bina@x.com','Mumbai','2023-02-11'),
 (3,'Chetan','chetan@x.com','Delhi','2023-03-21'),(4,'Divya','divya@x.com','Pune','2023-04-02'),
 (5,'Esha','esha@x.com','Nagpur','2023-05-19'),(6,'Farhan','farhan@x.com','Mumbai','2023-06-30');
CREATE TABLE products (product_id INT PRIMARY KEY, name VARCHAR(30), category VARCHAR(20), price DECIMAL(10,2));
INSERT INTO products VALUES
 (1,'Laptop','Electronics',55000),(2,'Phone','Electronics',30000),(3,'Desk','Furniture',9000),
 (4,'Chair','Furniture',4500),(5,'Notebook','Stationery',60),(6,'Pen','Stationery',10);
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT, order_date DATE, status VARCHAR(15));
INSERT INTO orders VALUES
 (101,1,'2024-01-05','Delivered'),(102,1,'2024-01-20','Delivered'),(103,2,'2024-01-22','Cancelled'),
 (104,3,'2024-02-03','Delivered'),(105,3,'2024-02-14','Delivered'),(106,4,'2024-02-25','Pending'),
 (107,1,'2024-03-02','Delivered'),(108,2,'2024-03-10','Delivered'),(109,4,'2024-03-18','Delivered'),
 (110,5,'2024-04-01','Delivered');
CREATE TABLE order_items (order_item_id INT PRIMARY KEY, order_id INT, product_id INT, quantity INT);
INSERT INTO order_items VALUES
 (1,101,1,1),(2,101,6,5),(3,102,3,1),(4,103,2,1),(5,104,2,2),(6,105,5,10),(7,106,4,2),(8,107,1,1),
 (9,107,4,1),(10,108,3,2),(11,109,6,20),(12,109,5,4),(13,110,2,1),(14,110,6,3),(15,104,4,1);
 
 -- ============ ACT ============
CREATE TABLE users (user_id INT PRIMARY KEY, name VARCHAR(30), email VARCHAR(50), signup_date DATE);
INSERT INTO users VALUES (1,'U1','a@x.com','2024-01-01'),(2,'U2','b@x.com','2024-01-03'),
 (3,'U3','a@x.com','2024-01-05'),(4,'U4','c@x.com','2024-02-01'),(5,'U5','b@x.com','2024-02-10');
CREATE TABLE logins (user_id INT, login_date DATE);
INSERT INTO logins VALUES (1,'2024-03-01'),(1,'2024-03-02'),(1,'2024-03-03'),(1,'2024-03-07'),
 (2,'2024-03-01'),(2,'2024-03-03'),(2,'2024-03-04'),(3,'2024-03-05'),(3,'2024-03-06'),
 (3,'2024-03-07'),(3,'2024-03-08'),(4,'2024-03-02');
CREATE TABLE transactions (txn_id INT PRIMARY KEY, user_id INT, amount DECIMAL(10,2), txn_date DATE);
INSERT INTO transactions VALUES (1,1,500,'2024-01-10'),(2,1,700,'2024-01-25'),(3,2,300,'2024-02-02'),
 (4,1,200,'2024-02-14'),(5,3,1000,'2024-02-20'),(6,2,450,'2024-03-05'),(7,3,250,'2024-03-09'),
 (8,4,800,'2024-03-15'),(9,1,650,'2024-03-30'),(10,2,150,'2024-04-04');
 
 -- ============ STU ============
CREATE TABLE students (student_id INT PRIMARY KEY, name VARCHAR(30), city VARCHAR(30));
INSERT INTO students VALUES (1,'Aarav','Pune'),(2,'Bhumi','Nanded'),(3,'Chirag','Pune'),
 (4,'Disha','Latur'),(5,'Eshan','Nanded');
CREATE TABLE enrollments (student_id INT, course VARCHAR(20), marks INT);
INSERT INTO enrollments VALUES (1,'Math',88),(1,'Physics',76),(2,'Math',92),(2,'Chemistry',81),
 (3,'Math',60),(3,'Physics',60),(4,'Physics',95),(5,'Math',70),(5,'Chemistry',55),(5,'Physics',70);
 
 -- ============ MISC ============
CREATE TABLE weather (id INT PRIMARY KEY, record_date DATE, temperature INT);
INSERT INTO weather VALUES (1,'2024-01-01',10),(2,'2024-01-02',25),(3,'2024-01-03',20),
 (4,'2024-01-04',30),(5,'2024-01-05',31);
CREATE TABLE stadium (id INT PRIMARY KEY, visit_date DATE, people INT);
INSERT INTO stadium VALUES (1,'2024-01-01',10),(2,'2024-01-02',109),(3,'2024-01-03',150),
 (4,'2024-01-04',99),(5,'2024-01-05',145),(6,'2024-01-06',1455),(7,'2024-01-07',199),(8,'2024-01-09',188);
CREATE TABLE contacts (id INT PRIMARY KEY, email VARCHAR(50));
INSERT INTO contacts VALUES (1,'a@x.com'),(2,'b@x.com'),(3,'a@x.com'),(4,'c@x.com'),(5,'b@x.com'),(6,'a@x.com');