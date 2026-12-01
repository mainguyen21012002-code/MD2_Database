CREATE DATABASE IF NOT EXISTS SS5_BT;
USE SS5_BT;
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
    ('Le Minh Chau');

INSERT INTO Orders (order_date, customer_id)
VALUES
    ('2026-11-01', 1),
    ('2026-11-03', 2),
    ('2026-11-05', 1);

INSERT INTO Order_items (order_id, product_name, quantity, price)
VALUES
    (1, 'Laptop Dell Inspiron', 1, 15000000),
    (1, 'Chuot Logitech', 2, 500000),
    (2, 'iPhone 15', 1, 22000000),
    (3, 'Ban phim co', 1, 1200000),
    (3, 'Tai nghe Sony', 1, 3500000);

SELECT o.Order_id, o.order_date, c.customer_name 
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

SELECT Order_id, product_name,quantity,price
FROM Order_items
ORDER BY Order_id;

SELECT Order_id, SUM(quantity*price) AS 'total_amount'
FROM Order_items
GROUP BY Order_id;

SELECT Order_id, SUM(quantity*price) AS 'total_amount'
FROM Order_items
GROUP BY Order_id
HAVING SUM(quantity*price) > 10000000;











