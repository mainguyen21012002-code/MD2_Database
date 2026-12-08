USE SS7_BT;
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    productType VARCHAR(100),
    price DOUBLE
);
CREATE INDEX idx_products_productType_price
ON products (productType, price);