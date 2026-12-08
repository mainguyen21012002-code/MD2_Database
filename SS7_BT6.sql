USE SS7_BT5;
DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    orderDate DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    totalOrder DECIMAL(12, 2)
);

CREATE INDEX idx_orders_orderDate_status
ON orders(orderDate, status);
