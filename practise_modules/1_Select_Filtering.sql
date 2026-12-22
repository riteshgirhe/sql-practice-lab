USE practise;
SHOW TABLES;

--  Display all columns of all employees.
SELECT * FROM employees;

--  Show only name and salary of every employee.
SELECT name , salary FROM employees;

--  List employees from Pune.
SELECT emp_id ,name ,city FROM employees
WHERE city='Pune';

-- List employees earning more than 90000.
SELECT emp_id ,name ,salary FROM employees
WHERE salary > 90000;

-- List employees from Pune or Delhi using IN.
SELECT emp_id ,name ,city FROM employees
WHERE city IN('Pune','Delhi');

-- List employees whose salary is between 60000 and 100000.
SELECT emp_id ,name ,salary FROM employees
WHERE salary BETWEEN 60000 AND 100000;

-- Show employees whose name starts with A.
SELECT EMP_ID , NAME FROM employees
WHERE name like 'A%';

--  Show employees whose name ends with 'a'.
SELECT EMP_ID ,NAME FROM EMPLOYEES
WHERE NAME LIKE '%A';

-- Show employees whose name has exactly 4 characters (use underscore wildcard).
SELECT EMP_ID ,NAME FROM EMPLOYEES
WHERE NAME LIKE '____';

-- Show distinct cities where employees live.
SELECT DISTINCT CITY FROM EMPLOYEES;

-- Count how many distinct cities exist.
SELECT COUNT(DISTINCT CITY) AS unique_city
FROM EMPLOYEES;

--  List employees sorted by salary descending, then name ascending.
SELECT EMP_ID ,NAME ,SALARY FROM EMPLOYEES 
ORDER BY SALARY DESC , NAME ASC;

-- Show the top 3 highest paid employees.
SELECT EMP_ID ,NAME,SALARY  FROM EMPLOYEES 
ORDER BY SALARY DESC
LIMIT 3;

-- Show employees hired after 1 Jan 2020.
SELECT EMP_ID , NAME , HIRE_DATE FROM EMPLOYEES
WHERE HIRE_DATE > '2020-01-01';

-- Show employees hired in the year 2021.
SELECT EMP_ID ,NAME ,HIRE_DATE FROM EMPLOYEES 
WHERE HIRE_DATE BETWEEN '2020-12-31' AND '2022-01-01';

SELECT EMP_ID , NAME , HIRE_DATE FROM EMPLOYEES
WHERE YEAR(HIRE_DATE) = 2021;

--  Find employees who do not have a manager.
SELECT NAME FROM EMPLOYEES
WHERE MANAGER_ID IS null;

-- Find employees who do not belong to any department.
SELECT NAME FROM EMPLOYEES 
WHERE DEPT_ID IS NULL;

-- List customers whose email contains 'an'.
USE ECOM;
SHOW TABLES;
SELECT * FROM CUSTOMERS;

SELECT CUSTOMER_ID , NAME ,EMAIL FROM CUSTOMERS
WHERE EMAIL LIKE '%an%' ;

-- List products priced above 1000 and belonging to Electronics.
SELECT PRODUCT_ID ,NAME ,PRICE  FROM PRODUCTS
WHERE PRICE > 1000 AND CATEGOrY = 'Electronics';

-- List orders that are not Delivered.
SELECT * FROM ORDERS
WHERE STATUS NOT LIKE 'DELIVERED';

--  Show the 5 most recent orders.
SELECT * FROM ORDERS
ORDER BY ORDER_DATE DESC
LIMIT 5;

--  Skip the first 2 rows and show the next 3 products by price (OFFSET).
SELECT * FROM PRODUCTS
ORDER BY PRICE DESC
LIMIT 5 OFFSET 2; 

-- Show orders placed in February 2024.
SELECT * FROM ORDERS 
WHERE ORDER_DATE BETWEEN '2024-01-31' AND '2024-03-01';

-- Show products whose name is NOT in ('Pen','Notebook').
SELECT * FROM PRODUCTS
WHERE NAME NOT IN ('PEN','Notebook');
