USE SS6_BT;

INSERT INTO orders (customerID, order_date)
VALUE (2, '2026-12-07');

INSERT INTO order_detail (order_id, product_id, quantity, price)
VALUES (4, 2, 1, 14000000),
       (4, 4, 1, 12000000);

SELECT SUM(quantity*price) AS total
FROM order_detail;

SELECT AVG(order_total.total_detail)
FROM(
    SELECT o.id, sum(od.quantity*od.price) AS total_detail
    FROM order_detail od 
    JOIN orders o ON o.id = od.order_id
    GROUP BY o.id
) AS order_total;

SELECT 
    o.id,
    o.customerID,
    o.order_date,
    sum(od.quantity*od.price) AS total_order
FROM orders o 
JOIN order_detail od ON od.order_id = o.id
GROUP BY o.id
ORDER BY total_order DESC
LIMIT 1;

SELECT 
    p.id,
    p.name, 
    od.price,
    SUM(od.quantity) AS total_quantity
FROM order_detail od 
JOIN products p ON p.id = od.product_id
GROUP BY p.id,  p.name, od.price
ORDER BY total_quantity DESC
LIMIT 3;

   












