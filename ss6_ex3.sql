USE session06_db;
-- 1.Tìm các sản phẩm có giá nằm trong một khoảng cụ thể
SELECT *
FROM products
WHERE price BETWEEN 0 AND 1500;
-- 2.Tìm các sản phẩm có tên chứa một chuỗi ký tự nhất định
SELECT *
FROM products
WHERE product_name LIKE 'Sam%';
-- 3.Tính giá trung bình của sản phẩm cho mỗi danh mục
SELECT c.catalog_name, AVG(p.price) AS 'avg_price'
FROM categories_ex6 c JOIN products p ON c.catalog_id=p.catalog_id
GROUP BY c.catalog_id;
-- 4.Tìm những sản phẩm có giá cao hơn mức giá trung bình của toàn bộ sản phẩm
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
    );
-- 5.Tìm sản phẩm có giá thấp nhất cho từng danh mục
SELECT p.*
FROM products p
GROUP BY p.product_id
HAVING p.price = (
    SELECT MIN(price)
    FROM products
    WHERE catalog_id = p.catalog_id
);
