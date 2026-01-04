USE session06_db;
-- Ex2
-- 1.Thêm 2 khách hàng mới vào bảng customers
INSERT INTO customers(customer_name, email)
VALUES ('Nguyễn Văn A', 'a@gmail.com'),
       ('Nguyễn Văn B','b@gmail.com');
SELECT * FROM customers;
-- 2.Liệt kê những khách hàng đã có ít nhất một đơn hàng
SELECT c.customer_name, COUNT(o.order_id) AS 'Tổng đơn hàng'
FROM customers c JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;
-- 3.Tìm những khách hàng chưa từng đặt đơn hàng nào
SELECT *
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
-- 4.Tính toán tổng doanh thu mà mỗi khách hàng đã mang lại
SELECT c.customer_id,
       c.customer_name,
       SUM(od.quantity * od.price) AS total
FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id
ORDER BY total DESC;
-- 5.Xác định khách hàng đã mua sản phẩm có giá cao nhất
SELECT DISTINCT c.customer_id, c.customer_name, c.email
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
         JOIN order_details od ON o.order_id = od.order_id
         JOIN products p ON od.product_id = p.product_id
WHERE p.price = (
    SELECT MAX(price) FROM products
);