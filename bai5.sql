CREATE DATABASE bai5_session7;
USE bai5_session7;

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,0)
);

INSERT INTO Courses (id, title, price) 
VALUES
(1, 'SQL Cơ bản', 500000),
(2, 'Python cho người mới', 300000),
(3, 'Java nâng cao', 700000),
(4, 'Data Analyst', 400000),
(5, 'Machine Learning', 900000);

SELECT 
    title,
    price,
    price - (
        SELECT AVG(price) 
        FROM Courses
    ) AS Price_Difference
FROM Courses;