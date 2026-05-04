create database college;
use college;
drop database college;

CREATE TABLE students (
    id INT,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Ritu', 20, 'Rajshahi'),
(2, 'Anika', 21, 'Dhaka'),
(3, 'Rahim', 22, 'Khulna');
SELECT * FROM students;
SELECT name, age FROM students;
SELECT * FROM students
WHERE city = 'Dhaka';
SELECT name FROM students
WHERE age > 20;
SELECT * FROM students
WHERE id = 1;