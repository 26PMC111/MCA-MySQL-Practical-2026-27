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

CREATE TABLE course
(
    course_id       INT             AUTO_INCREMENT PRIMARY KEY,
    course_name     VARCHAR(100)    NOT NULL,
    course_code     VARCHAR(20)     NOT NULL UNIQUE,
    course_duration INT             NOT NULL,
    course_fee      DECIMAL(10,2)   NOT NULL,
    course_status   VARCHAR(20)     DEFAULT 'Active',

    CONSTRAINT chk_duration CHECK (course_duration > 0),
    CONSTRAINT chk_fee      CHECK (course_fee >= 0)
);
DESCRIBE course;