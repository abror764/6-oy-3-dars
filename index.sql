create database lesson3;
\c lesson3;

--1 misol

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;

CREATE TABLE Customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(20)
);

CREATE TABLE Products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    price NUMERIC(10,2)
);

CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(id),
    product_id INT REFERENCES Products(id),
    quantity INT
);

INSERT INTO Customers (name, phone) VALUES
('Ali', '9983982883'),
('abror', '9989480388'),
('kamron', '998834736'),
('fohriddin', '99849837580'),
('diyorbek', '99838747587');

INSERT INTO Products (name, price) VALUES
('Iphone 17 pro max', 850),
('Iphone', 600),
('Iphone 11', 450),
('Iphone 15 pro', 300),
('Iphone 7', 80);

INSERT INTO Orders (customer_id, product_id, quantity) VALUES
(1, 2, 1),
(2, 1, 2),
(3, 3, 1),
(1, 4, 1),
(5, 5, 3);

-- JOIN 

SELECT c.name AS customer, p.name AS product, o.quantity
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
JOIN Products p ON o.product_id = p.id;

SELECT c.name, p.name AS product_name, o.quantity
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
JOIN Products p ON o.product_id = p.id;

SELECT p.name AS product_name
FROM Products p
LEFT JOIN Orders o ON p.id = o.product_id
WHERE o.id IS NULL;

SELECT *
FROM Customers c
FULL JOIN Orders o ON c.id = o.customer_id;


--2 misol

DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;

CREATE TABLE Students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Enrollments (
    student_id INT REFERENCES Students(id),
    course_id INT REFERENCES Courses(id),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO Students (name) VALUES
('Ali'),
('abror'),
('kamron'),
('fohriddin'),
('diyorbek');

INSERT INTO Courses (name) VALUES
('Dasturlash'),
('jismoniy tarbiya '),
('texnalogiya'),
('algebro'),
('informotika');

INSERT INTO Enrollments (student_id, course_id) VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 4),
(5, 5);

-- JOIN 

SELECT s.name AS student, c.name AS course
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
JOIN Courses c ON e.course_id = c.id;

SELECT s.name AS student, c.name AS course
FROM Students s
FULL JOIN Enrollments e ON s.id = e.student_id
FULL JOIN Courses c ON e.course_id = c.id
WHERE s.id IS NULL OR c.id IS NULL;
