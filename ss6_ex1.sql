-- 1. Tạo CSDL Session06_DB nếu chưa có CSDL nào tên là session06_db
create database if not exists session06_db;
-- 2. Sử dụng CSDL để tạo bảng
use session06_db;
-- 3. Tạo 1 bảng danh mục sản phẩm
create table if not exists categories(
                                         catalog_id int primary key auto_increment,
                                         catalog_name varchar(100) not null unique ,
                                         catalog_status bit default (1)
);
-- 4. Tạo bảng sản phẩm
create table product(
                        product_id char(4) primary key ,
                        product_name varchar(100) not null unique,
                        product_price float check(product_price>0),
                        product_status bit default (1)
);
/*
    insert into [table_name](column1, column2,..., columnN)
    values(value1, value2, ...., valueN)
    insert into [table_name]
    values(value1,....,valueN) --> mặc định thêm tất cả các cột trong bảng
    Lưu ý: Có thể thêm 1 hoặc nhiều dữ liệu cùng 1 lúc
*/
-- 5. Thêm một danh mục đầy đủ thông tin
insert into categories(catalog_name, catalog_status)
values ('Quần áo',1);
select * from categories;
-- 6. Thêm 2 danh mục có thông tin tên danh mục, trạng thái
insert into categories(catalog_name, catalog_status)
values ('Trang sức',0),
       ('Đồ điện tử',1);
-- 7. Thêm đầy đủ thông tin 1 sản phẩm
insert into product
values('P001', 'Áo sơ mi nam', 80, 1);
select * from product;
-- 8. Thêm 3 sản phẩm đầy đủ thông tin
INSERT INTO product
VALUES ('P002', 'Laptop Dell Inspiron 15', 15000000, 1),
       ('P003', 'Chuột Logitech M331', 350000, 1),
       ('P004', 'Bàn phím cơ Akko 3087', 1200000, 0);
SELECT * FROM product;
-- 9. Cập nhật giá sản phầm đã có
UPDATE product
SET product_price = '10000'
WHERE product_id = 'P001';
-- 10. Xóa 1 sản phẩm
DELETE FROM product
WHERE product_id = 'P001';
-- 10.Hiển thị tất cả sản phẩm, sắp xếp theo giá
SELECT * FROM product
ORDER BY product_price ASC;