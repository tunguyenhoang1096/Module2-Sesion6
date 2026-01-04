USE session06_db;
-- EX4
-- Sử dụng lại các bảng orders và order_details ở trong bài tập trước đó để thực hiện các yêu cầu sau:
-- 1.Thêm một đơn hàng mới vào bảng orders và chi tiết của đơn hàng đó vào bảng order_details.
-- thêm 1 đơn vào bằng orders
INSERT INTO orders(order_date, customer_id)
VALUES (CURRENT_DATE,'2');
-- thêm chi tiết đơn hàng vào bảng order_detail
INSERT INTO order_details (order_id, product_id, quantity, price)
VALUES  (7, 'P001', 2, 2500);
-- 2.Tính tổng doanh thu của toàn bộ cửa hàng.
SELECT SUM(quantity * price) AS total
FROM order_details;
-- 3.Tính doanh thu trung bình của mỗi đơn hàng
SELECT AVG(order_total) AS avg_order_revenue
FROM (
         SELECT order_id, SUM(quantity * price) AS order_total
         FROM order_details
         GROUP BY order_id
     ) t;