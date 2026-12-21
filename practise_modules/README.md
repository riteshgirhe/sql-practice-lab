# Practise Modules — SQL Practice by Topic

A set of topic-wise SQL practice modules built with **MySQL**. Each module has a set of questions that move from easy to interview-style, and the SQL file keeps every question as a comment above its query.

## Project Overview

Each module focuses on one SQL topic. Questions are grouped into three levels:

- **Level 1: Easy** — direct use of the concept
- **Level 2: Medium** — combining the concept with filtering, grouping or sorting
- **Level 3: Interview style** — problems that are commonly asked in SQL interviews

Modules 4, 5 and 6 come with their own `_tables.sql` file that creates the database and sample data for that module.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL

## Modules

| Module | File | Topic | Questions | Database |
|---|---|---|---|---|
| 0 | `0_Setup_Database.sql` | Setup: creates the `practise` database and sample tables | — | `practise` |
| 1 | `1_Select_Filtering.sql` | `SELECT`, filtering, sorting, `LIMIT` and `OFFSET`, dates | 24 | `practise` |
| 4 | `4_ Joins.sql` | Joins | 18 | `company_db` |
| 5 | `5_Set Operations.sql` | Set operations | 14 | `customers_db` |
| 6 | `6_ Functions.sql` | String, date, numeric and `NULL` functions | 16 | `employees_db_sets` |

Modules 2 and 3 are not added yet.

## Setup Files

| File | Creates | Tables |
|---|---|---|
| `0_Setup_Database.sql` | Database `practise` | `departments`, `employees`, `customers`, `products`, `orders`, `order_items`, `users`, `logins`, `transactions`, `students`, `enrollments`, `weather`, `stadium`, `contacts` |
| `4_ Joins_tables.sql` | Database `company_db` | `departments`, `employees`, `projects` |
| `5_Set Operations_tables.sql` | Database `customers_db` | `customers_2023`, `customers_2024` |
| `6_ Functions_tables.sql` | Database `employees_db_sets` | `employees` |

## Topics Covered

### Module 1 — Select and Filtering

- Selecting all columns or specific columns
- `WHERE` with comparison operators, `IN`, `BETWEEN`
- Pattern matching with `LIKE`, including the `_` wildcard
- `DISTINCT` and counting distinct values
- Sorting with `ORDER BY` on more than one column
- `LIMIT` and `OFFSET`
- Date filtering by year and by month
- `IS NULL` and `NOT IN`

### Module 4 — Joins

- `INNER JOIN`, `LEFT JOIN` and finding unmatched rows
- Counting and summing per group, including groups with zero rows
- Self-joins for employee–manager questions
- Departments with or without projects
- Highest average salary by department
- Finding unmatched rows on both sides
- `CROSS JOIN`

### Module 5 — Set Operations

- `UNION` and `UNION ALL`
- `INTERSECT` and `EXCEPT`
- Finding retained, churned and new customers
- Symmetric difference between two tables
- Doing the same work without `INTERSECT` and `EXCEPT`, using joins
- Adding a label column while combining tables

### Module 6 — Functions

- String functions: uppercase, length, substring, replace, clean-up of extra spaces
- Handling `NULL` with `COALESCE`
- Date functions: year, month, date ranges
- `CASE` to build labels and salary bands
- Rounding and percentage calculations
- Extracting parts of an email address

## Sample Queries

### Level 1: Top 3 Highest Paid Employees

```sql
SELECT emp_id, name, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;
```

### Level 2: Employees per Department, Including Empty Departments

```sql
SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e
    ON d.dept_id = e.dept_id
GROUP BY d.dept_name;
```

### Level 3: Churned Customers

```sql
SELECT *
FROM customers_2023
EXCEPT
SELECT *
FROM customers_2024;
```

## How to Run

1. Install MySQL Server and MySQL Workbench.
2. For module 1, run `0_Setup_Database.sql` first.
3. For modules 4, 5 and 6, run the matching `_tables.sql` file first. It creates the database and sample data.
4. Open the module file for the topic you want to practise.
5. Read the question in the comment, write your own query, then compare it with the solution in the file.

**Note:** `INTERSECT` and `EXCEPT` need MySQL 8.0.31 or later.

**Note:** The setup scripts use `CREATE DATABASE` without `IF NOT EXISTS` in some files. If the database already exists, drop it first or skip the create statement.

## Project Structure

```text
practise_modules/
├── 0_Setup_Database.sql
├── 1_Select_Filtering.sql
├── 4_ Joins_tables.sql
├── 4_ Joins.sql
├── 5_Set Operations_tables.sql
├── 5_Set Operations.sql
├── 6_ Functions_tables.sql
├── 6_ Functions.sql
└── README.md
```

## Learning Objective

To build SQL skills through topic-wise practice, from basic filtering to joins, set operations and functions, with questions that mirror what is asked in interviews.

## Author

**Ritesh Girhe**

Computer Science graduate from Fergusson College, Pune, interested in Data Analytics, Data Science, and Machine Learning.

- GitHub: [@riteshgirhe](https://github.com/riteshgirhe)
- LinkedIn: [Ritesh Girhe](https://www.linkedin.com/in/riteshgirhe/)
