/*
Purpose:
Creates a Course table to store course details.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. FOREIGN KEY
*/

USE college_db;

CREATE TABLE course
(
        course_id INT PRIMARY KEY AUTO_INCREMENT,
        course_code VARCHAR(20) NOT NULL UNIQUE,
        course_name VARCHAR(100) NOT NULL,
        credits INT CHECK (credits BETWEEN 1 AND 6),
        department_id INT NOT NULL,
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

DESCRIBE course;