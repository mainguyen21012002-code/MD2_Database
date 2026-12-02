CREATE DATABASE IF NOT EXISTS SS5_BT6;
USE SS5_BT6;

DROP TABLE IF EXISTS Order_items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL 
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE NOT NULL,
    customer_id INT,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_items (
    Order_id INT AUTO_INCREMENT,
    FOREIGN KEY(Order_id) REFERENCES Orders(Order_id),
    Customer_id INT ,
    FOREIGN KEY (Customer_id) REFERENCES Customers (customer_id),
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL CHECK(quantity >= 0),
    price DECIMAL(10,2) NOT NULL CHECK(price >= 0)
);
INSERT INTO Customers (customer_name)
VALUES
    ('Nguyen Van An'),
    ('Tran Thi Bich'),
    ('Le Minh Chau'),
    ('Pham Quoc Dung');

INSERT INTO Orders (order_date, customer_id)
VALUES
    ('2026-11-01', 1),
    ('2026-11-02', 2),
    ('2026-11-04', 1),
    ('2026-11-06', 3),
    ('2026-11-08', 4);

INSERT INTO Order_items (order_id, product_name, quantity, price)
VALUES
    (1, 'Laptop Dell Inspiron', 1, 15000000),
    (1, 'Chuot Logitech', 2, 500000),
    (2, 'iPhone 15', 1, 22000000),
    (3, 'Man hinh LG', 1, 8000000),
    (4, 'MacBook Air', 1, 25000000),
    (5, 'Ban phim co', 2, 1500000);

SELECT o.order_id, c.customer_name,
SUM(oi.quantity*oi.price) AS total_amount
FROM Orders o 
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_items oi ON o.Order_id = oi.Order_id
GROUP BY o.Order_id;














