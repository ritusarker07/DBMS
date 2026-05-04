
create database college ;
use college;
drop database college;

CREATE TABLE students (
    id INT,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks INT
);

INSERT INTO students VALUES
(1, 'Ritu', 20, 'Rajshahi', 80),
(2, 'Anika', 21, 'Dhaka', 90),
(3, 'Rahim', 22, 'Dhaka', 75),
(4, 'Karim', 23, 'Rajshahi', 85);
SELECT city, AVG(marks)
FROM students
GROUP BY city;
SELECT city, AVG(marks) AS avg_marks
FROM students
GROUP BY city
HAVING avg_marks > 80;
SELECT * FROM students
ORDER BY marks DESC;
SELECT * FROM students
ORDER BY age ASC;
CREATE VIEW top_students AS
SELECT name, marks
FROM students
WHERE marks > 80;
SELECT * FROM top_students;
CREATE INDEX idx_name
ON students(name);
DELIMITER //

CREATE PROCEDURE get_students()
BEGIN
    SELECT * FROM students;
END //

DELIMITER ;
CALL get_students();