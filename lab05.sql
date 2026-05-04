CREATE DATABASE join_demo;
USE join_demo;
drop database join_demo;
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
INSERT INTO Students VALUES
(1, 'Ritu', 101),
(2, 'Amit', 102),
(3, 'Sumi', NULL);

INSERT INTO Departments VALUES
(101, 'CSE'),
(102, 'EEE'),
(103, 'BBA');
SELECT * 
FROM Students
CROSS JOIN Departments;
SELECT *
FROM Students
NATURAL JOIN Departments;
SELECT Students.name, Departments.dept_name
FROM Students
LEFT JOIN Departments
ON Students.dept_id = Departments.dept_id;
SELECT Students.name, Departments.dept_name
FROM Students
RIGHT JOIN Departments
ON Students.dept_id = Departments.dept_id;
SELECT Students.name, Departments.dept_name
FROM Students
LEFT JOIN Departments
ON Students.dept_id = Departments.dept_id

UNION

SELECT Students.name, Departments.dept_name
FROM Students
RIGHT JOIN Departments
ON Students.dept_id = Departments.dept_id;