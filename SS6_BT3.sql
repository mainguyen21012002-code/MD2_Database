USE SS6_BT;

SELECT * FROM products WHERE price BETWEEN 12000000 and 15000000;
SELECT * FROM products WHERE name LIKE '%h%';
-- tim gia trung binh cho moi danh muc
SELECT AVG(p.price), c.name
FROM products p 
JOIN categories c ON c.id = p.category_id
GROUP BY p.category_id;

-- Tìm những sản phẩm có giá cao hơn mức giá trung bình của toàn bộ sản phẩm
SELECT price, name 
FROM products
WHERE price > ( 
    SELECT AVG(price)
    FROM products
);
-- Tìm sản phẩm có giá thấp nhất cho từng danh mục
SELECT p.id, c.name, p.price, p.name
FROM products p 
JOIN categories c ON c.id = p.category_id
WHERE p.price = ( 
    SELECT MIN(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)


