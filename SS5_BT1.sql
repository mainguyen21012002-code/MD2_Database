CREATE DATABASE IF NOT EXISTS SS5_BT;
USE SS5_BT;
DROP TABLE IF EXISTS students;
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    birth_year INT,
    gender VARCHAR(20),
    score INT CHECK (score >= 0)
);

INSERT INTO students (full_name,birth_year,gender,score)
VALUES ('Nguyen Van An', 2004, 'Male', 8.456),
    ('tran thi bich', 2003, 'Female', 7.823),
    ('Le Minh Chau', 2005, 'Female', 9.148),
    ('pham quoc dat', 2004, 'Male', 6.591),
    ('Vo Hoang Em', 2003, 'Female', 8.912),
    ('doan minh khoa', 2005, 'Male', 5.744);

-- hien thi student_id va full_name (viết hoa toàn bộ) - Bạn đầu chưa in hoa hết
-- AS full_name đặt lại tên cột hiển thị cho gọn đẹp (nếu bỏ AS full_name thì cột kết quả sẽ tên là UPPER(full_name)).
SELECT student_id, UPPER(full_name) AS full_name
FROM students; 
-- số tuổi của sinh viên (dựa vào năm hiện tại)
SELECT full_name, YEAR(now()) - birth_year AS birth_year
FROM students;
-- điểm trung bình được làm tròn 1 chữ số thập phân
SELECT full_name, ROUND(score,1) AS score
FROM students;
SELECT COUNT(student_id) AS student_id, MAX(score) AS max_score , MIN(score) AS min_score
FROM students;
























