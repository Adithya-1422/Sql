

-- ==========================================
-- 5. Insert Sample Data
-- ==========================================

-- Subjects
INSERT INTO Subjects (subject_name) VALUES
('Mathematics'),
('English'),
('Science'),
('History'),
('Computer');

-- Teachers
INSERT INTO Teachers (first_name, last_name, contact, subject_id) VALUES
('Alice', 'Brown', 987650001, 1),
('Robert', 'Green', 987650002, 2),
('Emma', 'White', 987650003, 3),
('Michael', 'Black', 987650004, 4),
('Sophia', 'Gray', 987650005, 5);

-- Students
INSERT INTO Students (first_name, last_name, dob, gender, contact, city) VALUES
('John', 'Doe', '2010-05-12', 'M', 9876543210, 'Mumbai'),
('Mary', 'Smith', '2009-11-23', 'F', 9876543221, 'Pune'),
('Alex', 'Johnson', '2011-02-14', 'M', 9876543232, 'Delhi'),
('Susan', 'Lee', '2010-08-09', 'F', 9876543243, 'Bangalore');

-- Classes
INSERT INTO Classes (class_name, teacher_id) VALUES
('Class 5A', 1),
('Class 5B', 2),
('Class 6A', 3),
('Class 6B', 4);

-- Enrollments
INSERT INTO Enrollments (student_id, class_id) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(1, 4),
(2, 3);

-- ==========================================
-- 6. Example Queries
-- ==========================================

-- Get all students in Class 5A
SELECT s.first_name, s.last_name, c.class_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Classes c ON e.class_id = c.class_id
WHERE c.class_name = 'Class 5A';

-- Get teacher for a student
SELECT t.first_name AS teacher_first, t.last_name AS teacher_last, 
       s.first_name AS student_first, s.last_name AS student_last
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Classes c ON e.class_id = c.class_id
JOIN Teachers t ON c.teacher_id = t.teacher_id
WHERE s.first_name = 'John';

-- List students with subjects
SELECT s.first_name, s.last_name, sub.subject_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Classes c ON e.class_id = c.class_id
JOIN Teachers t ON c.teacher_id = t.teacher_id
JOIN Subjects sub ON t.subject_id = sub.subject_id;
