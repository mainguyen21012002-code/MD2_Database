CREATE DATABASE IF NOT EXISTS SS5_BT;
USE SS5_BT;
DROP TABLE IF EXISTS products;
CREATE TABLE products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(50) NOT NULL,
category VARCHAR(50),
price DECIMAL(10,2)
);
INSERT INTO products (product_name, category, price)
VALUES
    ('Laptop Dell Inspiron 15', 'Laptop', 14500000),
    ('Laptop MacBook Pro 14', 'Laptop', 28000000),
    ('Laptop Asus VivoBook 14', 'Laptop', 11200000),
    ('iPhone 15 Pro Max', 'Phone', 26500000),
    ('Samsung Galaxy A55', 'Phone', 8900000),
    ('iPhone 14', 'Phone', 16000000),
    ('Samsung Galaxy Tab S9', 'Tablet', 13500000),
    ('iPad Air 5', 'Tablet', 14900000),
    ('Tai nghe Sony WH-1000XM5', 'Accessory', 6500000),
    ('Chuot Logitech MX Master 3S', 'Accessory', 2400000);

SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT product_name, category, price
FROM products
WHERE (category, price) IN (
    SELECT category, MAX(price)
    FROM products
    GROUP BY category
);
SELECT product_name, category, price
FROM products
WHERE(category) IN (
    SELECT category
    FROM products
    GROUP BY category
    HAVING MAX(price) > 20000000
);

SELECT category
    FROM products
    GROUP BY category
    HAVING MAX(price) > 20000000




















