CREATE DATABASE SS7_BT5;
USE SS7_BT5;
CREATE TABLE employees(
    id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2),
    CMND INT NOT NULL
);

CREATE VIEW v_employee_public AS 
SELECT 
    id,
    fullname,
    department
FROM employees;