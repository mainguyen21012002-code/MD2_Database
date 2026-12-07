USE SS6_BT;

SELECT c.id, p.name, c.name
FROM products p 
JOIN categories c ON p.category_id = c.id;

SELECT c.name, c.email, COUNT(o.id)
FROM customers c 
LEFT JOIN orders o ON o.customerID = c.id
GROUP BY c.id,c.name, c.email;



















