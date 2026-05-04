CREATE DATABASE agg_demo;
USE agg_demo;

CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);
INSERT INTO Students VALUES
(1, 'Ritu', 80),
(2, 'Amit', 60),
(3, 'Sumi', 90),
(4, 'Rahim', 70);
SELECT COUNT(*) AS total_students
FROM Students;
SELECT MAX(marks) AS highest_marks
FROM Students;
SELECT MIN(marks) AS lowest_marks
FROM Students;
SELECT AVG(marks) AS average_marks
FROM Students;
SELECT marks, COUNT(*) 
FROM Students
GROUP BY marks;