USE SS8_BT;
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employeeID INT PRIMARY KEY AUTO_INCREMENT,
    employeeName VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary > 0) NOT NULL
);

INSERT INTO employees (employeeName, salary) VALUES
('Nguyễn Minh Anh', 15000000.00),
('Trần Quốc Bảo', 18500000.00),
('Phạm Thu Hà', 14000000.00),
('Lê Đức Tài', 22000000.00),
('Võ Mỹ Duyên', 16500000.00);

DELIMITER //
CREATE PROCEDURE sp_get_avg_salary()
BEGIN 
-- Bước 1: Khai báo biến lưu lương trung bình (đặt ngay sau BEGIN)
    DECLARE v_avg_salary DECIMAL(10,2) DEFAULT 0.00;
-- Bước 2: Tính lương trung bình từ bảng employees và gán vào biến v_avg_salary
    SELECT AVG(salary) INTO v_avg_salary
    FROM employees;
    -- Bước 3: Hiển thị giá trị của biến ra màn hình
    SELECT v_avg_salary AS avg_salary;
    END //
DELIMITER ;
CALL sp_get_avg_salary();





