create database if not exists Exam_MD2;
use Exam_MD2;

drop table if exists HoaDon;
drop table if exists PhieuKham;
drop table if exists DichVu;
drop table if exists BenhNhan;
-- Tạo các bảng cho hệ thống Quản lý phòng khám:
-- Bang benh nhan
create table BenhNhan (
	benhnhan_id varchar(10) primary key not null,
    ho_ten varchar(100) not null,
    email varchar(100) not null unique,
    so_dien_thoai varchar(15) not null,
    dia_chi varchar(200)
);
-- Bang dich vu
create table DichVu (
	dichvu_id varchar(10) primary key not null,
    ten_dich_vu varchar(150) not null unique,
    gia_dich_vu DECIMAL(12,2) not null check (gia_dich_vu >0),
    trang_thai varchar(50) not null default 'Hoạt động',
    thoi_gian_uoc_tinh int not null 
);
-- Bang phieu kham
create table PhieuKham (
	phieukham_id int primary key not null auto_increment,
    benhnhan_id varchar(10) not null,
    foreign key (benhnhan_id) references BenhNhan(benhnhan_id),
    dichvu_id varchar(10) not null,
    foreign key (dichvu_id) references DichVu (dichvu_id),
    ngay_kham date not null, 
    ngay_tai_kham date,
    tong_tien decimal(12,2) default 0
);
-- Bang hoa don
create table HoaDon (
	hoadon_id int primary key not null auto_increment,
    phieukham_id int not null, 
    foreign key (phieukham_id) references PhieuKham (phieukham_id),
    phuong_thuc_tt varchar(50) not null,
    ngay_tt date not null,
    so_tien_tt DECIMAL(12,2) not null CHECK (so_tien_tt > 0)
);

-- tao thong tin cac bang

-- Bang benh nhan
insert into BenhNhan (benhnhan_id, ho_ten, email, so_dien_thoai, dia_chi)
values 	('BN001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', 0912345678, 'Hanoi, Vietnam'), 
		('BN002', 'Tran Thi Mai', 'mai.tran@example.com', 0923456789, 'Ho Chi Minh, Vietnam'), 
        ('BN003', 'Le Minh Hoang', 'hoang.le@example.com', 0934567890, 'Danang, Vietnam'), 
        ('BN004', 'Pham Hoang Nam', 'nam.pham@example.com', 0945678901, 'Hue, Vietnam'), 
        ('BN005', 'Vu Minh Thu', 'thu.vu@example.com', 0956789012, 'Hai Phong, Vietnam'), 
        ('BN006', 'Nguyen Thi Lan', 'lan.nguyen@example.com', 0967890123, 'Quang Ninh, Vietnam'), 
        ('BN007', 'Bui Minh Tuan', 'tuan.bui@example.com', 0978901234, 'Bac Giang, Vietnam'), 
        ('BN008', 'Pham Quang Hieu', 'hieu.pham@example.com', 0989012345, 'Quang Nam, Vietnam');

-- Bang dich vu
insert into DichVu (dichvu_id, ten_dich_vu, gia_dich_vu, trang_thai, thoi_gian_uoc_tinh)
values 	('DV001', 'Khám tổng quát', 200.0, 'Hoạt động', 30),
		('DV002', 'Chụp X-Quang', 150.0, 'Tạm ngưng', 15),
        ('DV003', 'Xét nghiệm máu', 300.0, 'Hoạt động', 20),
        ('DV004', 'Siêu âm 4D', 400.0, 'Hoạt động', 45),
        ('DV005', 'Khám chuyên khoa', 250.0, 'Hoạt động', 30),
        ('DV006', 'Nội soi dạ dày', 500.0, 'Hoạt động', 60),
        ('DV007', 'Khám mắt', 150.0, 'Hoạt động', 20),
        ('DV008', 'Khám tai mũi họng', 200.0, 'Tạm ngưng', 25);

-- Bang phieu kham
insert into PhieuKham (benhnhan_id, dichvu_id, ngay_kham, ngay_tai_kham, tong_tien)
values 	('BN001', 'DV001', '2026-09-01', '2026-09-10', 200.0),
		('BN002', 'DV002', '2026-09-02', '2026-09-11', 150.0),	
        ('BN003', 'DV003', '2026-09-03', '2026-09-12', 300.0),
        ('BN004', 'DV004', '2026-09-04', '2026-09-13', 400.0),
        ('BN005', 'DV005', '2026-09-05', '2026-09-14', 250.0),
        ('BN006', 'DV006', '2026-09-06', '2026-09-15', 500.0),
        ('BN007', 'DV007', '2026-09-07', '2026-09-16', 150.0),
        ('BN008', 'DV008', '2026-09-08', '2026-09-17', 200.0);

-- Bang hoa don
insert into HoaDon (phieukham_id, phuong_thuc_tt, ngay_tt, so_tien_tt)
values 	(1, 'Cash', '2026-09-01', 200.0),
		(2, 'Credit Card', '2026-09-02', 150.0),
        (3, 'Bank Transfer', '2026-09-03', 300.0),
        (4, 'Cash', '2026-09-04', 400.0),
        (5, 'Credit Card', '2026-09-05', 250.0),
        (6, 'Bank Transfer', '2026-09-06', 500.0),
        (7, 'Cash', '2026-09-07', 150.0),
        (8, 'Credit Card', '2026-09-08', 200.0);

-- Cap nhat lai bang phieu kham cong them 50.0 cho dich vu co trang thai hoat dong
update PhieuKham as p
join DichVu d on d.dichvu_id = p.dichvu_id
set p.tong_tien = d.gia_dich_vu + 50.0
where d.trang_thai = 'Hoạt động'
	and p.ngay_kham < curdate();

select * from PhieuKham;

-- xoa cac thanh toan co phuong thuc 'cash' va nho hon 200.0
delete from HoaDon 
where phuong_thuc_tt = 'Cash'
	and so_tien_tt < 200.0;

select * from HoaDon;

-- lay thong tin benh nhan
select benhnhan_id, ho_ten, email, so_dien_thoai, dia_chi 
from benhnhan
order by ho_ten asc;

-- Lay thong tin cac dich vu
select dichvu_id, ten_dich_vu, gia_dich_vu, thoi_gian_uoc_tinh 
from dichvu
order by gia_dich_vu desc;

-- Lay thong tin benh nhan va dich vu da dang ky
select b.benhnhan_id, b.ho_ten, p.dichvu_id, p.ngay_kham, p.ngay_tai_kham
from BenhNhan as b
join PhieuKham p on p.benhnhan_id = b.benhnhan_id;

-- Lay danh sach benh nhan va tong tien da thanh toan


-- Lay thong tin benh nha tu vi tri thu 2 den thu 4
select * from BenhNhan 
order by ho_ten asc
limit 3 offset 1;

-- Lấy danh sách bệnh nhân đã đăng ký ít nhất 2 phiếu khám và có tổng số tiền thanhtoán trên 500.0
select 	b.benhnhan_id, 
		b.ho_ten, 
        count(distinct p.phieukham_id) as 'so luong phieu',
        sum(p.tong_tien) as 'Tong tien thanh toan'
from BenhNhan b
join PhieuKham p on p.benhnhan_id = b.benhnhan_id
group by b.benhnhan_id, b.ho_ten
having count(distinct p.phieukham_id) >= 2
	and sum(p.tong_tien) > 500;

-- Lấy danh sách các dịch vụ có tổng số tiền thanh toán dưới 1000.0 và có ít nhất 3bệnh nhân đăng ký
select 	d.dichvu_id,
		d.ten_dich_vu, 
        d.gia_dich_vu, 
        sum(p.tong_tien) as 'Tong tien thanh toan'
from DichVu as d
join PhieuKham p on p.dichvu_id = d.dichvu_id
group by d.dichvu_id, d.ten_dich_vu
having sum(p.tong_tien) < 1000
	and count(distinct p.benhnhan_id) >= 3;

-- Lấy danh sách các bệnh nhân có tổng số tiền thanh toán lớn hơn 500.0
select 	b.benhnhan_id,
		b.ho_ten, 
		p.dichvu_id,
        sum(p.tong_tien) as 'Tong tien thanh toan'
from BenhNhan b
join PhieuKham p on b.benhnhan_id = p.benhnhan_id
group by  b.benhnhan_id, b.ho_ten, p.dichvu_id
having sum(p.tong_tien) >500.0;

-- Lấy danh sách các bệnh nhân (Mã BN, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh"hoặc địa chỉ (dia_chi) ở "Hanoi"
select benhnhan_id, ho_ten, email, so_dien_thoai
from BenhNhan
where ho_ten like '%Minh%' 
	or dia_chi = 'Hanoi'
order by ho_ten asc;

-- Lấy danh sách tất cả các dịch vụ (Mã dịch vụ, Tên dịch vụ, Giá), sắp xếp theo giá dịchvụ giảm dần
select dichvu_id, ten_dich_vu, gia_dich_vu
from DichVu
order by gia_dich_vu desc 
limit 3 offset 2;

-- TAO VIEW

-- tạo một view để lấy thông tin các dịch vụ và bệnh nhân đã đăng ký, với điều kiệnngày khám nhỏ hơn ngày 2026-09-08
create or replace view v_dichvu_benhnhan as
select d.dichvu_id, 
		d.ten_dich_vu, 
        b.benhnhan_id, 
        b.ho_ten
from PhieuKham p
join BenhNhan b on p.benhnhan_id = b.benhnhan_id
join DichVu d on p.dichvu_id = d.dichvu_id
where ngay_kham < '2026-09-08';

-- tạo một view để lấy thông tin bệnh nhân và phiếu khám đã đăng ký, với điềukiện giá dịch vụ lớn hơn 200.0
create or replace view v_benhnhan_phieukham as
select b.benhnhan_id, 
		b.ho_ten,
		d.dichvu_id, 
        d.gia_dich_vu
from PhieuKham p
join BenhNhan b on p.benhnhan_id = b.benhnhan_id
join DichVu d on p.dichvu_id = d.dichvu_id
where gia_dich_vu > 200.0;

-- Tao TRIGGER
-- tạo một trigger check_insert_phieukham để kiểm tra dữ liệu mỗi khi chèn vàobảng PhieuKham























