create database if not exists MD2;
use MD2;
-- xóa bảng nếu tồn tại
drop table if exists academic_logs;
drop table if exists enrollment_details;

drop table if exists enrollments;
drop table if exists students;
drop table if exists courses;

-- tạo 5 bảng courses,students, enrollments, enrollment_details, academic_logs
create table courses(
	course_id int primary key auto_increment,
    course_name varchar(100) not null,
    course_code varchar(20) not null unique,
    department varchar(100) not null,
    creation_date date not null
);
create table students(
	student_id int primary key auto_increment,
    full_name varchar(100) not null,
    major varchar(100) not null,
    phone_number varchar(15) not null unique,
    gpa decimal(3,1) default 4.0 check( gpa >= 0.0 and gpa <= 4.0)
);
create table enrollments (
	enrollment_id int primary key auto_increment,
    course_id int,
    foreign key (course_id) references courses(course_id),
    student_id int,
    foreign key (student_id) references students(student_id),
    enroll_time datetime not null,
    credits int check (credits > 0),
    status varchar(50) check (status IN ('Pending', 'Completed', 'Dropped'))
);
create table enrollment_details (
	detail_id int primary key auto_increment,
    enrollment_id int,
    foreign key(enrollment_id) references enrollments(enrollment_id),
    attendance_check varchar(150) not null,
    detail_date datetime default(current_date())
);
create table academic_logs (
	log_id int primary key auto_increment,
    enrollment_id int,
    foreign key (enrollment_id) references enrollments(enrollment_id),
    student_id int,
	foreign key (student_id) references students(student_id),
    detail_id int,
    foreign key (detail_id) references enrollment_details( detail_id),
	log_time datetime not null,
	note text 
);

-- chèn 5 dữ liệu cho các bảng trên

insert into courses (course_id, course_name, course_code, department, creation_date) 
values 	(1, 'Lập trình Java', 'JAVA01', 'CNTT', '2023-12-03'),
		(2, 'Cấu trúc dữ liệu', 'DSA02', 'Khoa học máy tính', '1996-11-25'),
        (3, 'Cơ sở dữ liệu', 'SQL03', 'CNTT', '2001-07-08'),
        (4, 'Mạng máy tính', 'NET04', 'Truyền thông', '1998-01-19'),
        (5, 'Trí tuệ nhân tạo', 'AI05', 'Khoa học máy tính', '2000-09-30');
        
insert into students (student_id, full_name, major, phone_number, gpa)
values 	(1, 'Nguyễn Văn Hải', 'Hệ thống TT', 0931112223, 3.8),
		(2, 'Trần Thu Hà', 'Kỹ thuật PM', 0932223334, 4.0),
        (3, 'Lê Quốc Tuấn', 'An toàn TT', 0933334445, 3.6),
        (4, 'Phạm Minh Châu', 'Dữ liệu lớn', 0934445556, 3.9),
        (5, 'Hoàng Gia Bảo', 'Kỹ thuật PM', 0935556667, 3.7);

insert into enrollments (enrollment_id, course_id, student_id, enroll_time, credits, status)
values 	(7001, 1, 1, '2024-05-20 08:00', 3, 'Pending'),
		(7002, 2, 2, '2024-05-20 09:30', 4, 'Completed'),
		(7003, 3, 3, '2024-05-20 10:15', 3, 'Pending'),
        (7004, 4, 5, '2024-05-21 07:00', 3, 'Completed'),
        (7005, 5, 4, '2024-05-21 08:45', 4, 'Dropped');

insert into enrollment_details (detail_id, enrollment_id, attendance_check, detail_date)
values 	(8001, 7002, 'Đủ điều kiện thi','2024-05-20 10:00'),
		(8002, 7004, 'Vắng 1 buổi','2024-05-21 08:00'),
		(8003, 7001, 'Đang học', '2024-05-21 09:00'),
        (8004, 7003, 'Nghỉ phép','2024-05-20 11:00' ),
        (8005, 7005, 'Không đi học','2024-05-21 09:00');

insert into academic_logs (enrollment_id, student_id, log_time, note)
values 	(7001, 1, '2024-05-20 09:05', 'Bắt đầu lớp học'),
		(7002, 2, '2024-05-20 10:05', 'Hoàn tất môn học'),
		(7003, 3, '2024-05-20 11:10', 'Đang sắp xếp lịch bù'),
        (7004, 5, '2024-05-21 08:10', 'Chờ phê duyệt điểm'),
        (7005, 4, '2024-05-21 09:05', 'Hủy do vắng quá số buổi');
        

SET SQL_SAFE_UPDATES = 0;
-- update tăng thêm 1 tín chỉ cho các bản ghi
update enrollments as e
join courses as c
	on e.course_id = c.course_id
set e.credits = e.credits + 1
where e.status = 'Completed'
	and c.creation_date < '2000-01-01';
-- Xóa các bản ghi theo yêu cầu
delete from academic_logs 
where log_time < '2024-05-20';    
    
SET SQL_SAFE_UPDATES = 1;

-- TRUY VẤN CƠ BẢN
-- Liệt kê các thông tin sinh viên
select full_name, major, gpa 
from students 
where gpa > 3.8 or gpa ='Kỹ thuật PM';
-- Liệt kê các thông tin môn học 
select course_name, course_code 
from courses
where creation_date between '1998-01-01' and '2001-12-31'
	and course_code like 'A%';
-- Liệt kê các bản ghi đăng ký 
select enrollment_id, enroll_time, credits
from enrollments
ORDER BY credits desc 
limit 2;

-- TRUY VẤN NÂNG CAO
-- Liệt kê các thông tin xử lý học vụ 
select c.course_name, s.full_name, s.major, e.credits, e.enroll_time
from courses c
join enrollments e on e.course_id = c.course_id
join students s on e.student_id = s.student_id;

-- liệt kê các thông tin sinh viên
select s.full_name, sum(e.credits) as 'Tổng số tín chỉ'
from students s 
join enrollments e on e.student_id = s.student_id
where status = 'Completed'
group by s.student_id, s.full_name
having sum(e.credits) > 120;
-- liệt kê các thông tin sinh viên
select student_id, full_name, gpa
from students
where gpa = (
	select max(gpa)
    from students
);

-- INDEX & VIEW
-- tạo chỉ mục trên bảng enrollments 
create index idx_enrollment_status_credits on enrollments (status, credits);
show index from enrollments;
-- tạo khung hình dữ liệu 
CREATE OR REPLACE VIEW vw_student_academic_summary AS
SELECT
    s.student_id,
    s.full_name,
    COUNT(e.enrollment_id) AS total_courses,
    COALESCE(SUM(e.credits), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
    ON s.student_id = e.student_id
   AND status <> 'Dropped'
GROUP BY s.student_id, s.full_name;
SELECT * FROM vw_student_academic_summary;

-- TRIGGER
-- Ghi log khi enrollments.status chuyển sang 'Completed'
DROP TRIGGER IF EXISTS trg_after_enrollment_completed;

DELIMITER //

CREATE TRIGGER trg_after_enrollment_completed
AFTER UPDATE ON enrollments
FOR EACH ROW
BEGIN
    IF NEW.status = 'Completed'
       AND NOT (OLD.status <=> 'Completed') THEN
        INSERT INTO academic_logs (enrollment_id, student_id, note, log_time)
        VALUES (NEW.enrollment_id, NEW.student_id, 'Course completed', NOW());
    END IF;
END //

DELIMITER ;        

-- Tăng gpa thêm 0.1 (tối đa 4.0) khi INSERT Completed
DROP TRIGGER IF EXISTS trg_after_enrollment_insert_completed;

DELIMITER //

CREATE TRIGGER trg_after_enrollment_insert_completed
AFTER INSERT ON enrollments
FOR EACH ROW
BEGIN
    IF NEW.status = 'Completed' THEN
        UPDATE students
        SET gpa = LEAST(4.0, COALESCE(gpa, 0) + 0.1)
        WHERE student_id = NEW.student_id;
    END IF;
END //

DELIMITER ;





























