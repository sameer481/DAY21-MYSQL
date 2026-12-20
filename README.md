# Second Normal Form (2NF) in MySQL

## What is 2NF?
**Second Normal Form (2NF)** is a database normalization level that eliminates **partial dependencies** in a table.

A table is in **2NF** if and only if:
1. It is already in **First Normal Form (1NF)** (atomic values, no repeating groups, unique rows).
2. Every **non-prime attribute** (a column that is not part of any candidate key) is **fully functionally dependent** on the **entire primary key** — meaning there are no **partial dependencies**.

---

## Key Concepts

- **Composite Primary Key**: A primary key made up of two or more columns (e.g., `(student_id, course_id)`).
- **Partial Dependency**: Occurs when a non-key attribute depends on only *part* of a composite primary key rather than the whole key.
  - Note: If a table has a single-column primary key and is in 1NF, it is automatically in 2NF because partial dependency is impossible.
- **Full Functional Dependency**: A non-key attribute depends on the entire composite primary key, not a subset of it.

---

## Why 2NF Matters (Anomalies Prevented)

Without 2NF, a table suffers from:
- **Update Anomaly**: Changing a student's name or a course's instructor requires updating multiple rows, risking inconsistency.
- **Insertion Anomaly**: You cannot add a new course without enrolling at least one student (if `student_id` is part of the primary key).
- **Deletion Anomaly**: Deleting the last student enrolled in a course also deletes all information about that course.

---

## Example: Converting 1NF to 2NF

### Before (1NF, violates 2NF)
Consider an `enrollments_1nf` table with composite primary key `(student_id, course_id)`:

| student_id | course_id | student_name | course_name | instructor | grade |
|------------|-----------|--------------|-------------|------------|-------|
| 1          | 101       | Alice        | SQL Basics  | Dr. Smith  | A     |
| 1          | 102       | Alice        | Python      | Prof. Lee  | B     |
| 2          | 101       | Bob          | SQL Basics  | Dr. Smith  | A     |

**Partial Dependencies:**
- `student_name` depends only on `student_id` (not `course_id`).
- `course_name` and `instructor` depend only on `course_id` (not `student_id`).
- Only `grade` depends on the full key `(student_id, course_id)`.

### After (2NF)
Decompose into three tables so every non-key attribute depends on the full primary key:

1. **`students`** (`student_id` PK, `student_name`)
2. **`courses`** (`course_id` PK, `course_name`, `instructor`)
3. **`enrollments`** (`student_id` PK/FK, `course_id` PK/FK, `grade`)

---

## Files in This Repository
- `README.md` — Theory and explanation of 2NF
- `2nf_queries.sql` — MySQL queries demonstrating 1NF vs. 2NF tables, data insertion, and `JOIN` queries
