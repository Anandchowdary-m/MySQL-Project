CREATE DATABASE CollegeDB;
USE CollegeDB;

-- Students Table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE
);

-- Courses Table
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    instructor VARCHAR(100)
);

-- Enrollments Table (Tracks which students are enrolled in which courses)
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Students
INSERT INTO Students (name, age, email) VALUES 
('Alice Johnson', 20, 'alice@example.com'),
('Bob Smith', 22, 'bob@example.com');

-- Insert Courses
INSERT INTO Courses (course_name, instructor) VALUES 
('Database Systems', 'Dr. Brown'),
('Web Development', 'Prof. Miller');

-- Enroll Students in Courses
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES 
(1, 1, '2025-04-02'),
(2, 2, '2025-04-02');

-- Get all students
SELECT * FROM Students;

-- Get all courses
SELECT * FROM Courses;

-- Get all enrollments with student and course details
SELECT
    Enrollments.enrollment_id,
    Students.name AS student_name,
    Courses.course_name,
    Enrollments.enrollment_date
FROM Enrollments
JOIN Students ON Enrollments.student_id = Students.student_id
JOIN Courses ON Enrollments.course_id = Courses.course_id;
