CREATE DATABASE IF NOT EXISTS SS8_BT;
USE SS8_BT;

DROP TABLE IF EXISTS students;

CREATE TABLE students(
    studentID INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(50) NOT NULL,
    classes VARCHAR(20) NOT NULL
);

INSERT INTO students (fullname, classes) VALUES 
('Nguyễn Văn An', 'IT-Tsubasa-01'),
('Trần Thị Bình', 'IT-Tsubasa-01'),
('Lê Hoàng Cường', 'IT-Tsubasa-02');

DROP PROCEDURE IF EXISTS sp_get_all_students;
DELIMITER $$
CREATE PROCEDURE sp_get_all_students()
BEGIN 
    SELECT studentID, fullname, classes
    FROM students;
END $$
DELIMITER ;

CALL sp_get_all_students();