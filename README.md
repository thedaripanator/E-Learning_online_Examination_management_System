# E-Learning and Online Examination Management System

A relational database for managing students, courses, enrollments and exam results, built with SQL as a DBMS mini project at Siddaganga Institute of Technology, Tumakuru.

## Features

- Normalized (3NF) four-table schema
- Composite primary key to prevent duplicate enrollments
- Composite foreign key so results can only be recorded for enrolled students
- `CHECK`, `UNIQUE`, `NOT NULL` and `DEFAULT` constraints for data validity
- Reports for enrollment counts, course averages, toppers and rankings

## Tech Stack

- MySQL 8.0.16+ or MariaDB 10.2.1+ (earlier MySQL versions ignore `CHECK` constraints)
- Tested on MariaDB 10.11

## Database Schema

| Table | Columns | Keys |
|---|---|---|
| `Student` | student_id, name, email, dept | PK: `student_id` |
| `Course` | course_id, title, instructor_name, duration_weeks | PK: `course_id` |
| `Enrollment` | student_id, course_id, enroll_date, status | PK: (`student_id`, `course_id`); FKs to `Student`, `Course` |
| `ExamResult` | result_id, student_id, course_id, marks | PK: `result_id`; FK: (`student_id`, `course_id`) to `Enrollment` |

```mermaid
erDiagram
    Student ||--o{ Enrollment : enrolls
    Course ||--o{ Enrollment : has
    Enrollment ||--o| ExamResult : "is assessed by"
```

## Project Structure

```
.
├── schema.sql      # Database and table definitions
├── data.sql        # Sample data
├── queries.sql     # Reporting queries and view
├── E-Learning_and_Online_Examination_Management_System_Report.pdf
└── README.md
```

## Getting Started

> **Warning:** `schema.sql` drops any existing database named `elearning_db`.

```bash
git clone <your-repo-url>
cd <your-repo-folder>

mysql -u root -p < schema.sql
mysql -u root -p elearning_db < data.sql
mysql -u root -p elearning_db < queries.sql
```

## Sample Data

12 students, 5 courses, 24 enrollments and 18 exam results.

## Queries

| # | Query | SQL concept |
|---|---|---|
| Q1 | Students enrolled in a given course | `JOIN`, `ORDER BY` |
| Q2 | Number of students per course | `LEFT JOIN`, `GROUP BY` |
| Q3 | Average marks per course | `AVG`, `GROUP BY` |
| Q4 | Courses with average marks above 60 | `HAVING` |
| Q5 | Student, course and marks report | Three-table `JOIN` |
| Q6 | Students not enrolled in any course | `LEFT JOIN ... IS NULL` |
| Q7 | Topper of each course | Subquery with `MAX` |
| Q8 | Students scoring above their course average | Correlated subquery |
| Q9 | Students who completed a course | Filtering on status |
| Q10 | Student performance with grades | `VIEW`, `CASE` |
| Bonus | Rank students within each course | `DENSE_RANK()` window function |

## Limitations

- No front end or user authentication
- One exam result per student per course
- Grade bands are illustrative (Distinction ≥ 75, First Class ≥ 60, Pass ≥ 40)

## Future Scope

- Question banks, online test delivery and automatic marking
- Multiple exam attempts per enrollment
- Stored procedures and triggers
- Web or mobile front end with role-based access
- Indexing and performance testing on larger datasets

## Team

- Sayondeep Daripa
- Shagun
- Shamitha H S
- Sharadhi H N

Department of Computer Science and Engineering, Siddaganga Institute of Technology, Tumakuru (2026–2027)
