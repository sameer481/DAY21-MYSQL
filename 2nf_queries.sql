-- ============================================================
-- DAY 21: Second Normal Form (2NF) in MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS day21_2nf;
USE day21_2nf;

-- ============================================================
-- 1. Table in 1NF (Violates 2NF due to Partial Dependencies)
--    Composite Primary Key: (student_id, course_id)
-- ============================================================
CREATE TABLE enrollments_1nf (
    student_id INT,
    course_id INT,
    student_name VARCHAR(100),
    course_name VARCHAR(100),
    instructor VARCHAR(100),
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO enrollments_1nf (student_id, course_id, student_name, course_name, instructor, grade) VALUES
(1, 101, 'Alice', 'SQL Basics', 'Dr. Smith', 'A'),
(1, 102, 'Alice', 'Python', 'Prof. Lee', 'B'),
(2, 101, 'Bob', 'SQL Basics', 'Dr. Smith', 'A');

SELECT * FROM enrollments_1nf;

-- ============================================================
-- 2. Decomposing into 2NF
--    Remove partial dependencies by splitting into 3 tables
-- ============================================================

-- Table 1: Students (depends only on student_id)
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

-- Table 2: Courses (depends only on course_id)
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor VARCHAR(100) NOT NULL
);

-- Table 3: Enrollments (grade depends on full key: student_id + course_id)
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Insert data into 2NF tables
INSERT INTO students (student_id, student_name) VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO courses (course_id, course_name, instructor) VALUES
(101, 'SQL Basics', 'Dr. Smith'),
(102, 'Python', 'Prof. Lee');

INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 101, 'A'),
(1, 102, 'B'),
(2, 101, 'A');

-- ============================================================
-- 3. Querying 2NF Tables using JOIN
-- ============================================================
SELECT 
    s.student_id,
    s.student_name,
    c.course_id,
    c.course_name,
    c.instructor,
    e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_id;
