USE SS7_BT;

DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

CREATE INDEX idx_employees_department
ON employees (department);