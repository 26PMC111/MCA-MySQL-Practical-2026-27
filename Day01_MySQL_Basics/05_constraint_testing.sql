/*
Purpose:
Tests the constraints applied to the Department,
Student and Course tables.
*/

USE college_db;
INSERT INTO department (department_name, building)
VALUES ('Computer Applications', 'Main Block');
INSERT INTO course (course_code, course_name, credits, department_id)
VALUES ('MCA101', 'Database Management Systems', 4, 1);
SELECT * FROM department;
SELECT * FROM course;