CREATE DATABASE college;
USE college;
drop database college;
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
ALTER TABLE students
ADD email VARCHAR(100);
ALTER TABLE students
MODIFY age INT;
ALTER TABLE students
CHANGE name full_name VARCHAR(50);
ALTER TABLE students
DROP COLUMN city;
DROP TABLE students;
DROP DATABASE college;
select*from students;