CREATE DATABASE IF NOT EXISTS SS4_BT6;
USE SS4_BT6;
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    quantity INT NOT NULL CHECK (quantity >= 0)
);

INSERT INTO products (product_name,category,price,quantity)
VALUES ('Laptop Dell Inspiron 15', 'Laptop', 14500000, 10),
    ('Laptop MacBook Air M2', 'Laptop', 24000000, 5),
    ('Laptop Asus VivoBook 14', 'Laptop', 11200000, 0),
    ('Samsung Galaxy S24', 'Phone', 18500000, 8),
    ('Samsung Galaxy A55', 'Phone', 8900000, 15),
    ('iPhone 15', 'Phone', 19500000, 6),
    ('Samsung Galaxy Tab S9', 'Tablet', 13500000, 7),
    ('iPad Air 5', 'Tablet', 14900000, 4),
    ('Tai nghe Sony WH-1000XM5', 'Accessory', 6500000, 0);

SELECT * FROM products WHERE price BETWEEN 5000000 AND 15000000;
SELECT * FROM products WHERE category IN ('Laptop','Tablet');
SELECT * FROM products WHERE product_name LIKE 'Sam%';
SELECT * FROM products WHERE NOT category = 'Phone';

UPDATE products
SET price = price - price * 0.05
WHERE category = 'Laptop';
SELECT product_name, category, price FROM products WHERE category = 'Laptop';

DELETE FROM products WHERE quantity = 0;
SELECT product_name, category, quantity FROM products;














