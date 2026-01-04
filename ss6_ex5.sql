USE session06_db;
-- EX5:
-- Tạo các bảng và thêm dữ liệu cho bảng
-- Bảng customers
CREATE TABLE customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL ,
    email VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO customers(customer_name, email)
VALUES ('An', 'an@gmail.com'),
       ('Bình', 'binh@gmail.com'),
       ('Chi', 'chi@gmail.com'),
       ('Dũng', 'dung@gmail.com'),
       ('Hà', 'ha@gmail.com'),
       ('Khanh', 'khanh@gmail.com');
-- Bảng categories
CREATE TABLE categories_ex6(
    catalog_id INT PRIMARY KEY AUTO_INCREMENT,
    catalog_name VARCHAR(100) NOT NULL UNIQUE
);
INSERT INTO categories_ex6(catalog_name)
VALUES ('Laptop'),
       ('Phone'),
       ('Accessory');
-- Bảng products
CREATE TABLE products(
    product_id CHAR(4) PRIMARY KEY ,
    product_name VARCHAR(100) NOT NULL UNIQUE ,
    price DECIMAL(10,0),
    catalog_id INT,
    FOREIGN KEY (catalog_id) REFERENCES categories_ex6(catalog_id)
);
INSERT INTO products
VALUES ('P001','MacBook Pro', 2000, 1),
       ('P002','Dell XPS', 1800, 1),
       ('P003','HP Spectre', 1700, 1),
       ('P004','iPhone 15', 1200, 2),
       ('P005','Samsung S23', 1000, 2),
       ('P006','Mouse Logitech', 50, 3); -- chưa bán
-- Bảng orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO orders(customer_id,order_date)
VALUES (1, '2025-01-01'),
       (2, '2025-01-02'),
       (3, '2025-01-03'),
       (1, '2025-01-05'),
       (4, '2025-01-06'),
       (5, '2025-01-07');
-- Bảng order_detail
CREATE TABLE order_details (
    order_id INT,
    product_id CHAR(4),
    quantity INT,
    price DECIMAL(10,0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO order_details
VALUES (1, 'P001', 1, 2000),
       (1, 'P004', 2, 1200),
       (2, 'P002', 1, 1800),
       (3, 'P003', 1, 1700),
       (4, 'P001', 1, 2000),
       (5, 'P004', 1, 1200),
       (6, 'P005', 3, 1000);

-- 1.Liệt kê sản phẩm cùng với tên danh mục tương ứng.
SELECT p.product_name,c.catalog_name
FROM products p JOIN categories_ex6 c ON p.catalog_id = c.catalog_id;
-- 2.Đếm số đơn hàng của từng khách hàng.
SELECT c.customer_name, COUNT(o.order_id) AS 'Tổng số đơn hàng'
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;
-- 3.Xác định 5 khách hàng có tổng doanh thu chi tiêu cao nhất.
SELECT c.customer_name,
       SUM(od.quantity * od.price) AS total_spent
FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN order_details od ON o.order_id = od.order_id
GROUP BY  c.customer_name
ORDER BY total_spent DESC
LIMIT 5;
-- 4.Tìm các sản phẩm chưa từng xuất hiện trong bất kỳ đơn hàng nào.
SELECT p.product_name
FROM products p LEFT JOIN order_details od ON p.product_id = od.product_id
WHERE od.product_id IS NULL;
-- 5.Tìm những khách hàng đã mua sản phẩm thuộc danh mục có số lượng sản phẩm lớn nhất.
-- 5.1 Tìm danh mục có số lượng sản phẩm lớn nhất (1-Laptop)

-- 5.2 Tìm khách hàng đã mua sản phẩm thuộc danh mục Laptop