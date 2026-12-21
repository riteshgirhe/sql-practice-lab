# Employee Salary Analysis — Window Functions

A hands-on SQL project built with **MySQL** to analyze employee salaries using window functions: averages, running totals, row numbering, ranking, and comparing a row with the previous or next row.

## Project Overview

The project uses the `employee_management` database, which contains the `employees` and `departments` tables created in the SQL Joins project.

Unlike `GROUP BY`, window functions calculate values across a set of related rows **without collapsing them into one row**. Every employee stays visible in the result, next to a calculated value such as the department average or their salary rank.

The project includes **10 practice queries** covering window aggregates, `PARTITION BY`, cumulative totals, ranking functions, and `LAG()` / `LEAD()`.

## Technologies Used

- MySQL 8.0 or later (window functions are not available in MySQL 5.7)
- MySQL Workbench
- SQL

## Database Schema

**Database:** `employee_management`

### Table: `employees`

| Column | Description |
|---|---|
| `employee_id` | Unique employee ID |
| `employee_name` | Employee name |
| `salary` | Employee salary |
| `department_id` | Employee's department ID |
| `manager_id` | Manager's employee ID |

The script reuses the existing `employees` table from the Employee Management System project. It does not create any tables or data.

## Queries Included

| # | Task | Concepts |
|---|---|---|
| 1 | Show each employee's salary next to the average salary of all employees | `AVG() OVER()` |
| 2 | Show each employee's salary next to their department's average salary | `AVG() OVER(PARTITION BY)` |
| 3 | Calculate a cumulative (running) salary total ordered by employee ID | `SUM() OVER(ORDER BY)`, `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` |
| 4 | Assign a unique row number by salary, highest to lowest | `ROW_NUMBER()` |
| 5 | Rank employees by salary, highest to lowest | `RANK()` |
| 6 | Rank employees by salary with no gaps in ranks | `DENSE_RANK()` |
| 7 | Rank employees within each department by salary | `DENSE_RANK() OVER(PARTITION BY ... ORDER BY)` |
| 8 | Show each employee's salary with the previous employee's salary | `LAG()` |
| 9 | Show each employee's salary with the next employee's salary | `LEAD()` |
| 10 | Show previous, current and next salary side by side | `LAG()`, `LEAD()` |

## SQL Concepts Practiced

- The `OVER()` clause
- Window aggregates: `AVG()` and `SUM()`
- `PARTITION BY` to calculate within groups
- Window `ORDER BY` for running totals
- Explicit window frames with `ROWS BETWEEN`
- Ranking functions: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`
- Tie-breaking in `ROW_NUMBER()` with a second sort column
- Row comparison with `LAG()` and `LEAD()`

## Ranking Functions Compared

When two employees have the same salary, the three ranking functions behave differently:

| Function | Ties | Next rank after a tie |
|---|---|---|
| `ROW_NUMBER()` | Always unique, ties are broken by the sort order | Continues 1, 2, 3, 4 |
| `RANK()` | Tied rows share the same rank | Skips ranks, for example 1, 2, 2, 4 |
| `DENSE_RANK()` | Tied rows share the same rank | No gaps, for example 1, 2, 2, 3 |

## Sample Queries

### 1. Department-wise Average Salary with Every Employee Row

```sql
SELECT employee_name, salary, department_id,
       AVG(salary) OVER (PARTITION BY department_id) AS avg_sal
FROM employees;
```

### 2. Running Total of Salaries

```sql
SELECT employee_name, salary,
       SUM(salary) OVER (
           ORDER BY employee_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cum_sal
FROM employees;
```

### 3. Rank Employees Within Each Department

```sql
SELECT employee_name, salary, department_id,
       DENSE_RANK() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS dense_rank_high_to_low
FROM employees;
```

### 4. Previous and Next Employee Salary

```sql
SELECT employee_name, salary,
       LAG(salary)  OVER (ORDER BY employee_id) AS prev_sal,
       LEAD(salary) OVER (ORDER BY employee_id) AS next_sal
FROM employees;
```

## How to Run

1. Install MySQL Server 8.0 or later and MySQL Workbench.
2. Set up the `employee_management` database using the script from the SQL Joins project (`02-sql-joins/employee_department.sql`).
3. Open `employee_window_functions.sql` in MySQL Workbench.
4. Execute the script against the existing database.
5. Run the queries one by one and compare each result with the original `employees` table.

**Note:** This script uses `USE employee_management;` and assumes the `employees` table already exists with sample data.

**Note:** `LAG()` returns `NULL` for the first row and `LEAD()` returns `NULL` for the last row, because there is no previous or next row to read.

## Project Structure

```text
.
├── employee_window_functions.sql
└── README.md
```

## Learning Objectives

- Calculate averages and totals without collapsing rows.
- Compare each employee with the company-wide and department-level average.
- Build running totals using a window `ORDER BY` and an explicit frame.
- Choose the right ranking function for ties: `ROW_NUMBER()`, `RANK()` or `DENSE_RANK()`.
- Rank rows separately inside each group using `PARTITION BY`.
- Compare a row with its neighbours using `LAG()` and `LEAD()`.

## Author

**Ritesh Girhe**

Computer Science graduate from Fergusson College, Pune, interested in Data Analytics, Data Science, and Machine Learning.

- GitHub: [@riteshgirhe](https://github.com/riteshgirhe)
- LinkedIn: [Ritesh Girhe](https://www.linkedin.com/in/riteshgirhe/)

---

**Project:** Employee Salary Analysis — Window Functions  
**Database:** MySQL  
**Focus:** Analytical SQL with window functions
