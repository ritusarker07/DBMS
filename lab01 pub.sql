CREATE DATABASE college;
USE college;
drop database college;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
INSERT INTO students (id, name, age, city)
VALUES 
(1, 'Ritu', 20, 'Rajshahi'),
(2, 'Anika', 21, 'Dhaka'),
(3, 'Rahim', 22, 'Khulna');
UPDATE students
SET city = 'Chittagong'
WHERE id = 2;
UPDATE students
SET age = 23, city = 'Sylhet'
WHERE id = 3;
DELETE FROM students
WHERE id = 1;

SELECT * FROM students;