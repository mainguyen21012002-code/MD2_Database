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

-- Bai tap 2 SS6
CREATE TABLE IF NOT EXISTS customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customerID INT,
    FOREIGN KEY(customerID) REFERENCES customers(id),
    order_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS order_detail (
    order_id INT,
    product_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    quantity INT CHECK(quantity > 0) NOT NULL,
    price DOUBLE CHECK(price > 0) NOT NULL
);

INSERT INTO customers (name, email)
VALUES ('Vo Phuc Khang', 'Khang2@gmail.com'),
       ('Vo Manh Hung', 'Hung23@gmail.com'),
       ('Nguyen Manh Khang', 'Khang25@gmail.com');


INSERT INTO orders (customerID, order_date)
VALUES (1, '2026-11-01'),
       (1, '2026-11-02'),
       (2, '2024-3-3');

-- Liệt kê những khách hàng đã có ít nhất một đơn hàng
SELECT name, COUNT(o.id) AS 'total_orders'
FROM customers c 
LEFT JOIN orders o ON o.customerID = c.id
GROUP BY c.id, c.name;

-- Tìm những khách hàng chưa từng đặt đơn hàng nào
SELECT c.name
FROM customers c 
LEFT JOIN orders o ON o.customerID = c.id
WHERE o.customerID IS NULL;

-- Tính toán tổng doanh thu mà mỗi khách hàng đã mang lại
INSERT INTO order_detail (order_id, product_id, quantity, price)
VALUES (1, 1, 1, 15000000 ),
        (1, 4, 2, 12000000),
        (2, 2, 1, 14000000),
        (3, 1, 2, 15000000);

SELECT c.name, SUM(od.quantity * od.price) AS 'total_revenue'
FROM customers c 
LEFT JOIN orders o ON o.customerID = c.id
LEFT JOIN order_detail od ON od.order_id = o.id
GROUP BY c.id, c.name;

-- Xác định khách hàng đã mua sản phẩm có giá cao nhất
SELECT DISTINCT c.name, p.name, od.price
FROM customers c 
JOIN orders o ON o.customerID = c.id
JOIN order_detail od ON od.order_id = o.id
JOIN products p ON p.id = od.product_id
WHERE od.price = ( 
    SELECT MAX(price)
    FROM order_detail
);






































