USE EMP;
SHOW TABLES;
SELECT * FROM EMPLOYEES;

-- Employees earning more than the company average salary.
SELECT E.NAME ,E.SALARY FROM EMPLOYEES E
WHERE E.SALARY > (SELECT AVG(E2.SALARY) FROM EMPLOYEES E2 )
ORDER BY E.SALARY DESC;

-- Employee(s) with the highest salary.
SELECT MAX(SALARY) FROM EMPLOYEES ;        -- Does not return the employee's name.  -- Returns only the maximum salary value.

SELECT NAME ,SALARY FROM EMPLOYEES 
ORDER BY SALARY DESC
LIMIT 5;                                   -- Does not necessarily return all employees tied at the highest salary.

SELECT NAME ,SALARY FROM EMPLOYEES 
WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEES);

-- Second highest salary using a subquery.
SELECT E.NAME ,SALARY FROM EMPLOYEES E
WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOYEES )
ORDER BY SALARY DESC
LIMIT 1;   -- Limitation: If multiple employees have the second-highest salary, this query returns only one employee.

SELECT NAME ,SALARY FROM EMPLOYEES 
ORDER BY SALARY DESC 
LIMIT 1 OFFSET 1;  -- Limitation: It finds the second row, not necessarily the second-highest distinct salary. Duplicate highest salaries can affect the result.

SELECT E.NAME ,SALARY 
FROM EMPLOYEES E
WHERE SALARY = (SELECT MAX(SALARY) 
				FROM EMPLOYEES 
				WHERE SALARY < (SELECT MAX(SALARY) 
								FROM EMPLOYEES) );
                                
--  Employees earning more than the average of their own department (correlated).
SELECT E1.NAME ,E1.SALARY 
FROM EMPLOYEES E1
WHERE E1.SALARY > (SELECT AVG(E2.SALARY)
				FROM EMPLOYEES E2
                WHERE E1.DEPT_ID =E2.DEPT_ID);
                
--  Departments that have at least one employee earning above 120000 (use EXISTS).
SELECT D.DEPT_ID ,D.DEPT_NAME  -- Return a constant
FROM DEPARTMENTS D 
WHERE EXISTS (SELECT 1 FROM EMPLOYEES E WHERE E.DEPT_ID =D.DEPT_ID AND E.SALARY > 120000);

--  Departments with no employees using NOT EXISTS.
SELECT D.DEPT_ID ,D.DEPT_NAME 
FROM DEPARTMENTS D 
WHERE NOT EXISTS ( SELECT 1 FROM EMPLOYEES E WHERE D.DEPT_ID = E.DEPT_ID ); 

SELECT E.EMP_ID, E.NAME, E.DEPT_ID
FROM EMPLOYEES E
WHERE NOT EXISTS (
    SELECT 1
    FROM DEPARTMENTS D
    WHERE D.DEPT_ID = E.DEPT_ID
);

-- Employees working in departments located in Pune using IN.
SELECT NAME ,CITY
FROM EMPLOYEES 
WHERE CITY IN (SELECT CITY FROM EMPLOYEES WHERE CITY = 'PUNE');  -- This checks employees' own city, not their department's location.

SELECT NAME ,CITY
FROM EMPLOYEES 
WHERE CITY ='PUNE';  -- directly finds employees whose city is Pune, not employees working in departments located in Pune.

SELECT NAME ,CITY
FROM EMPLOYEES 
WHERE DEPT_ID IN (SELECT DEPT_ID FROM DEPARTMENTS WHERE CITY = 'PUNE');

--  Employees whose salary equals the maximum salary of any other department.


-- Departments whose average salary is higher than the overall average.
SELECT D.DEPT_NAME 
FROM DEPARTMENTS D
WHERE (SELECT AVG(E.SALARY)
FROM EMPLOYEES E
WHERE E.DEPT_ID = D.DEPT_ID)
> (SELECT AVG(SALARY) FROM EMPLOYEES);

-- Employees hired earlier than the earliest hired employee of Sales.
SELECT NAME , HIRE_DATE ,DEPT_ID
FROM EMPLOYEES 
WHERE HIRE_DATE < (
	SELECT MIN(HIRE_DATE) 
    FROM EMPLOYEES E 
    JOIN DEPARTMENTS D
    ON D.DEPT_ID = E.DEPT_ID
    WHERE D.DEPT_ID = 20);
    
SELECT NAME , HIRE_DATE ,DEPT_ID
FROM EMPLOYEES 
WHERE HIRE_DATE < (
	SELECT MIN(HIRE_DATE) 
    FROM EMPLOYEES E 
    JOIN DEPARTMENTS D
    ON D.DEPT_ID = E.DEPT_ID
    WHERE D.DEPT_NAME = 'SALES');
    
-- Show each employee with the department average salary as an extra column (scalar subquery).
SELECT
    E.NAME,
    E.SALARY,
    E.DEPT_ID,
    (
        SELECT AVG(E2.SALARY)
        FROM EMPLOYEES E2
        WHERE E2.DEPT_ID = E.DEPT_ID
    ) AS DEPT_AVG_SALARY
FROM EMPLOYEES E;

-- Use a derived table in FROM to get the top earner per department.
SELECT E.NAME , T.DEPT_ID ,T.MAX_SAL
FROM (SELECT DEPT_ID ,MAX(SALARY) AS MAX_SAL FROM EMPLOYEES GROUP BY DEPT_ID) AS T
JOIN EMPLOYEES E ON E.DEPT_ID =T.DEPT_ID 
ORDER BY T.DEPT_ID;

-- Customers whose total spend is greater than the average customer spend.


-- Products priced above the average price of their category.
USE ECOM;
SHOW TABLES;

SELECT P1.CATEGORY ,P1.PRICE
FROM PRODUCTS P1
WHERE P1.PRICE > (SELECT AVG(P2.PRICE) FROM PRODUCTS P2 WHERE P1.CATEGORY = P2.CATEGORY);

-- Orders containing more than 2 line items.
SELECT ORDER_ID
FROM ORDER_ITEMS
GROUP BY ORDER_ID
HAVING COUNT(*) > 2;

SELECT * FROM PRODUCTS;
SELECT * FROM EMPLOYEES;