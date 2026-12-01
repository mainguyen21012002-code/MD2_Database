CREATE DATABASE IF NOT EXISTS SS5_BT;
USE SS5_BT;

CREATE TABLE employees(
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(50) NOT NULL,
department VARCHAR(50),
salary DECIMAL(10,2)
);
INSERT INTO employees (full_name, department, salary)
VALUES ('Nguyen Van An', 'IT', 18000000),
    ('Tran Thi Bich', 'IT', 15000000),
    ('Le Minh Chau', 'IT', 14000000),
    ('Pham Quoc Dat', 'IT', 16500000),
    ('Vo Hoang Em', 'HR', 10500000),
    ('Doan Minh Khoa', 'HR', 11500000),
    ('Bui Thanh Lan', 'HR', 12500000),
    ('Hoang Gia Minh', 'Sales', 13000000),
    ('Dang Thu Nga', 'Sales', 9500000),
    ('Ngo Tuan Phuong', 'Sales', 11000000),
    ('Ly Khanh Quynh', 'Sales', 14000000),
    ('Trinh Duc Tai', 'Marketing', 10000000);

SELECT COUNT(emp_id) AS 'So luong nhan vien', department
FROM employees
GROUP BY department;
SELECT AVG(salary) AS 'Luong trung binh', department
FROM employees
GROUP by department;
SELECT COUNT(emp_id) AS 'Total', department
FROM employees
GROUP BY  department
HAVING COUNT(emp_id) > 3;
SELECT AVG(salary) AS 'Luong trung binh', department
FROM employees
GROUP BY  department
HAVING AVG(salary) > 12000000;









