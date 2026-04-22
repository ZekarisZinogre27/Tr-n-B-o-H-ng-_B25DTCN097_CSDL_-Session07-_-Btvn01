DROP DATABASE IF EXISTS vdcb1;
CREATE DATABASE vdcb1;
USE vdcb1;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    instructor_id INT
);

INSERT INTO Courses (id,title,price,instructor_id)
VALUES 
	(1, 'Khóa học SQL Cơ bản', 200, 5),
	(2, 'Khóa học SQL Nâng cao', 300, 5),
	(3, 'Lập trình C++', 200, 2),
	(4, 'Thiết kế Web', 400, 3),
	(5, 'Data Science', 300, 4);

SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);