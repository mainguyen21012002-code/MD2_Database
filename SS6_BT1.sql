CREATE DATABASE IF NOT EXISTS SS6_BT; 
USE SS6_BT;
-- xoá bảng con trước products, rồi đến xoá bảng cha categories
DROP TABLE IF EXISTS order_detail;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
-- tạo bảng danh mục
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL
);
-- tạo bảng sản phẩm
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price DOUBLE NOT NULL CHECK (price >= 0),
    category_id INT,
    FOREIGN KEY(category_id) REFERENCES categories(id)
);
-- thêm danh sách vào bảng danh mục 
INSERT INTO categories (name)
VALUES ('Thiet bi dien tu'),
       ('Thiet bi nong lanh'),
       ('Cong cu dung cu');
-- thêm danh sách vào bảng sản phẩm
INSERT INTO products (name, price, category_id)
VALUES ('Dien thoai', 11000000, 1),
       ('May tinh bang', 14000000, 1),
       ('Dieu hoa', 25000000, 2),
       ('Tivi', 12000000, 3);
-- cập nhật lại giá của 1 sản phẩm có id là 1
UPDATE products
SET price = 15000000
where id = 1;
-- xoá 1 sản phẩm có id là 3
DELETE FROM products WHERE id = 3;
-- sắp xếp giá theo thứ tự từ cao đến thăp 
SELECT * FROM products ORDER BY price DESC;
-- Thống kê số lượng sản phẩm cho từng danh mục
SELECT 
    c.name, 
    COUNT(p.id) AS 'total product'
FROM categories c 
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id;








































