CREATE DATABASE IF NOT EXISTS course_management;
USE course_management;

CREATE TABLE IF NOT EXISTS users (
    userId INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    designation VARCHAR(100),
    role VARCHAR(30) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS courses (
    courseId INT PRIMARY KEY AUTO_INCREMENT,
    courseName VARCHAR(150) NOT NULL,
    description TEXT,
    startDate DATE,
    endDate DATE,
    totalPlannedHours DECIMAL(8,2),
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS modules (
    moduleId INT PRIMARY KEY AUTO_INCREMENT,
    courseId INT NOT NULL,
    moduleName VARCHAR(150) NOT NULL,
    description TEXT,
    plannedHours DECIMAL(8,2),
    status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (courseId) REFERENCES courses(courseId) ON DELETE CASCADE
);

USE course_management;

USE course_management;

INSERT INTO users (name, email, password, phone, designation, role, status)
VALUES
('Asha Patil', 'asha@gmail.com', 'asha123', '9876543210', 'Senior Teacher', 'Trainer', 'Active'),
('Rahul Jadhav', 'rahul@gmail.com', 'rahul123', '9876543211', 'Software Developer', 'Trainer', 'Active'),
('Sneha Kulkarni', 'sneha@gmail.com', 'sneha123', '9876543212', 'Student', 'Student', 'Active'),
('Aditya Shinde', 'aditya@gmail.com', 'aditya123', '9876543213', 'Student', 'Student', 'Active'),
('Neha Deshmukh', 'neha@gmail.com', 'neha123', '9876543214', 'Administrator', 'Admin', 'Active'),
('Rohan More', 'rohan@gmail.com', 'rohan123', '9876543215', 'Student', 'Student', 'Inactive'),
('Pooja Pawar', 'pooja@gmail.com', 'pooja123', '9876543216', 'Lecturer', 'Trainer', 'Active');

INSERT INTO courses
(courseName, description, startDate, endDate, totalPlannedHours, status)
VALUES
('Web Development', 'HTML CSS and JavaScript', '2026-01-01', '2026-03-31', 120, 'Active'),
('Java Programming', 'Core Java and OOP concepts', '2026-02-01', '2026-05-31', 150, 'Active'),
('Database Engineering', 'MySQL and database concepts', '2026-03-01', '2026-04-30', 80, 'Active'),
('Machine Learning', 'Introduction to ML algorithms', '2026-04-01', '2026-06-30', 100, 'Active'),
('Python Programming', 'Python basics and advanced concepts', '2026-01-01', '2026-02-28', 90, 'Inactive'),
('Computer Networks', 'Networking protocols and architecture', '2026-05-01', '2026-07-31', 110, 'Active');

INSERT INTO modules
(courseId, moduleName, description, plannedHours, status)
VALUES
(1, 'HTML', 'HTML tags and forms', 20, 'Active'),
(1, 'CSS', 'Styling and layouts', 30, 'Active'),
(1, 'JavaScript', 'Functions, objects and DOM', 40, 'Active'),

(2, 'Java Basics', 'Variables and operators', 25, 'Active'),
(2, 'OOP Concepts', 'Inheritance and polymorphism', 35, 'Active'),
(2, 'Exception Handling', 'Handling runtime errors', 20, 'Active'),

(3, 'SQL Queries', 'DML and DDL commands', 20, 'Active'),
(3, 'Normalization', 'Database normalization', 25, 'Active'),
(3, 'Joins', 'Different types of joins', 15, 'Active'),

(4, 'KNN', 'K nearest neighbour algorithm', 20, 'Active'),
(4, 'Decision Tree', 'Classification algorithm', 25, 'Active'),

(5, 'Python Basics', 'Loops and functions', 20, 'Inactive'),

(6, 'TCP and UDP', 'Transport layer protocols', 30, 'Active');

SELECT * FROM modules;