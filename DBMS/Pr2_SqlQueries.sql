DROP DATABASE IF EXISTS office;
CREATE DATABASE office;
USE office;

-- DDL
CREATE TABLE dept (
    dno INT PRIMARY KEY,
    dname VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE emp (
    eno INT PRIMARY KEY AUTO_INCREMENT,
    ename VARCHAR(20) NOT NULL,
    sal INT CHECK (sal > 0),
    city VARCHAR(20) DEFAULT 'Pune',
    dno INT,
    FOREIGN KEY (dno) REFERENCES dept(dno)
);

CREATE VIEW v_emp AS SELECT ename, sal FROM emp WHERE sal > 20000;
CREATE VIEW emp_syn AS SELECT * FROM emp;
CREATE INDEX idx_name ON emp(ename);

-- DML (13 Queries)
INSERT INTO dept VALUES (1, 'IT'), (2, 'HR');
INSERT INTO emp (ename, sal, city, dno) VALUES
('Raj', 30000, 'Pune', 1),
('Neha', 15000, 'Mumbai', 2),
('Amit', 40000, 'Pune', 1),
('Sara', 25000, 'Delhi', 2);

SELECT * FROM emp_syn;
SELECT * FROM v_emp;
SELECT ename, sal FROM emp WHERE sal > 20000 AND city = 'Pune';
SELECT ename, sal FROM emp WHERE sal BETWEEN 20000 AND 35000;
SELECT ename FROM emp WHERE ename LIKE 'A%';
SELECT ename, sal + 1000 FROM emp;
SELECT COUNT(*), SUM(sal), AVG(sal), MAX(sal), MIN(sal) FROM emp;
SELECT UPPER(ename), LOWER(city), LENGTH(ename) FROM emp;
SELECT dno, COUNT(*) FROM emp GROUP BY dno ORDER BY dno;
SELECT ename FROM emp WHERE city = 'Pune' UNION SELECT ename FROM emp WHERE sal > 30000;
UPDATE emp SET sal = 35000 WHERE eno = 1;
DELETE FROM emp WHERE eno = 2;
SELECT * FROM emp;