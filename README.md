# 🚀 SQL Practice Lab – Learning Roadmap

A collection of hands-on **MySQL** projects and practice sets that cover SQL from beginner to advanced level. Each folder focuses on one topic, with a SQL script and a README that explains the queries.

## Learning Modules

| # | Folder | Topic | Queries | Status |
|---|---|---|---|---|
| 1 | [`01-sql-fundamentals`](./01-sql-fundamentals) | Filtering, sorting, aggregate functions, `GROUP BY`, `HAVING`, `CASE WHEN` | 15 | ✅ Done |
| 2 | [`02-sql-joins`](./02-sql-joins) | `INNER`, `LEFT` and `RIGHT` joins, self-joins | 10 | ✅ Done |
| 3 | [`03-subqueries-ctes`](./03-subqueries-ctes) | Subqueries, `EXISTS`, Common Table Expressions (CTEs) | 10 | ✅ Done |
| 4 | [`04-window-functions`](./04-window-functions) | `OVER()`, `PARTITION BY`, ranking, `LAG` and `LEAD` | 10 | ✅ Done |
| 5 | [`practise_modules`](./practise_modules) | Topic-wise practice: select and filtering, joins, set operations, functions | 72 | 🚧 In progress |
| 6 | Stored Procedures | — | — | 📅 Planned |
| 7 | Query Optimization | — | — | 📅 Planned |

## Repository Structure

```text
sql-practice-lab/
├── 01-sql-fundamentals/      # Student Management System
├── 02-sql-joins/             # Employee Management System
├── 03-subqueries-ctes/       # Employee Salary Analysis
├── 04-window-functions/      # Window functions on employee data
├── practise_modules/         # Easy to interview-level practice sets
└── README.md
```

## Where to Start

1. Start with `01-sql-fundamentals`. It creates its own database and data.
2. Move to `02-sql-joins`. It creates the `employee_management` database.
3. Continue with `03-subqueries-ctes` and `04-window-functions`. Both reuse the `employee_management` database from the joins project, so run the joins script first.
4. Use `practise_modules` for extra practice. Run its setup script before each module (see its README).

## Technologies Used

- MySQL 8.0 or later
- MySQL Workbench
- SQL

## Practice Goals

- Write readable and efficient SQL queries.
- Solve real-world database problems.
- Practice interview-oriented SQL questions.
- Build practical database analysis skills.

## Author

**Ritesh Girhe**

Computer Science graduate from Fergusson College, Pune, interested in Data Analytics, Data Science, and Machine Learning.

- GitHub: [@riteshgirhe](https://github.com/riteshgirhe)
- LinkedIn: [Ritesh Girhe](https://www.linkedin.com/in/riteshgirhe/)
