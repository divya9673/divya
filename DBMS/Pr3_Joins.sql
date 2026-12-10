-- 1. Create and select the database
CREATE DATABASE company_db;
USE company_db;

-- Disable safe update mode (prevents errors during UPDATE/DELETE in MySQL Workbench)
SET SQL_SAFE_UPDATES = 0;

-- 2. Create Tables
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- 3. Insert Sample Data
INSERT INTO Department VALUES
(10, 'IT', 'Pune'),
(20, 'HR', 'Mumbai'),
(30, 'Sales', 'Delhi'),
(40, 'Finance', 'Bangalore'); -- Note: No employees in Finance

INSERT INTO Employee VALUES
(101, 'Amit', 60000, 10, NULL),
(102, 'Sneha', 45000, 10, 101),
(103, 'Rahul', 50000, 20, 101),
(104, 'Priya', 35000, 30, 103),
(105, 'Karan', 40000, NULL, 101); -- Note: Karan has no department

-- ==========================================
-- PART A: ALL TYPES OF JOINS
-- ==========================================

-- Query 1: INNER JOIN (Only matching records from both tables)
SELECT e.emp_name, d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id;

-- Query 2: LEFT JOIN (All employees + matching departments)
SELECT e.emp_name, d.dept_name
FROM Employee e
LEFT JOIN Department d ON e.dept_id = d.dept_id;

-- Query 3: RIGHT JOIN (All departments + matching employees)
SELECT e.emp_name, d.dept_name
FROM Employee e
RIGHT JOIN Department d ON e.dept_id = d.dept_id;

-- Query 4: FULL OUTER JOIN (MySQL uses UNION of LEFT and RIGHT JOIN)
SELECT e.emp_name, d.dept_name
FROM Employee e
LEFT JOIN Department d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_name, d.dept_name
FROM Employee e
RIGHT JOIN Department d ON e.dept_id = d.dept_id;

-- Query 5: CROSS JOIN (Every employee paired with every department)
SELECT e.emp_name, d.dept_name
FROM Employee e
CROSS JOIN Department d;

-- ==========================================
-- PART B: SUB-QUERIES & DML STATEMENTS
-- ==========================================

-- Query 7: Single-Row Sub-Query (Employees earning more than average salary)
SELECT emp_name, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

-- Query 8: Multi-Row Sub-Query using IN (Employees in Pune or Mumbai)
SELECT emp_name, dept_id
FROM Employee
WHERE dept_id IN (SELECT dept_id FROM Department WHERE location IN ('Pune', 'Mumbai'));

-- Query 9: DML INSERT (Add a new employee)
INSERT INTO Employee VALUES (106, 'Neha', 48000, 20, 103);

-- Query 10: DML UPDATE with Sub-Query (Increase IT department salary by 5000)
UPDATE Employee
SET salary = salary + 5000
WHERE dept_id = (SELECT dept_id FROM Department WHERE dept_name = 'IT');

-- Query 11: DML DELETE (Remove employee 106)
DELETE FROM Employee
WHERE emp_id = 106;

-- ==========================================
-- PART C: VIEWS
-- ==========================================

-- Query 12: CREATE VIEW and Display it
CREATE VIEW IT_Employees AS
SELECT e.emp_id, e.emp_name, e.salary, d.location
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

SELECT * FROM IT_Employees;