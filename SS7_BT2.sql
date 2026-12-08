USE SS7_BT;

DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50)
);
CREATE TABLE orders (
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATE,
    customerID INT,
    FOREIGN KEY (customerID) REFERENCES customers (id)
);

CREATE VIEW v_order_info AS
SELECT 
    o.orderID,
    o.orderDate,
    c.name AS customer_name
FROM customers c 
JOIN orders o ON o.customerID = c.id;

