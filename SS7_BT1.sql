CREATE DATABASE IF NOT EXISTS SS7_BT;
USE SS7_BT;

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    dob INT CHECK (dob >= 1900),
    class VARCHAR(20),
    address VARCHAR(100)
);

CREATE VIEW v_student_basic AS
SELECT
    id,
    name,
    class
FROM students;

SELECT * FROM v_student_basic;
