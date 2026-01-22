-- Delete a specific enrollment
DELETE FROM Enrollments
WHERE enrollment_id = 3;

-- Delete all students in a class (careful!)
DELETE FROM Students
WHERE student_id IN (SELECT student_id FROM Enrollments WHERE class_id = 2);
