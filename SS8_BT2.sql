USE SS8_BT;
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0) NOT NULL,
    category VARCHAR(50) NOT NULL
);

INSERT INTO products (productName, price, category) VALUES 
('Áo thun basic', 150000.00, 'Thời trang'),
('Quần jean ống đứng', 320000.00, 'Thời trang'),
('Bàn phím cơ', 850000.00, 'Điện tử'),
('Chuột không dây', 290000.00, 'Điện tử'),
('Bình giữ nhiệt', 180000.00, 'Gia dụng');

DELIMITER //
CREATE PROCEDURE sp_get_products_by_category (IN p_category VARCHAR(50))
BEGIN
    SELECT productName, price, category 
    FROM products
    WHERE category = p_category;
END //
DELIMITER ;

CALL sp_get_products_by_category ('Thời trang');