create database session3_bt6;
use session3_bt6;

create table products(
	product_id char(5) primary key,
    product_name varchar(255) not null,
    product_size enum('L', 'M', 'XL'),
    price decimal(18,4) not null
);

-- chèn dữ liệu 
INSERT INTO products (product_id, product_name, product_size, price)
VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000),     -- NULL size + giá âm
('P05', 'Áo khoác jeans', 'L', 550000),
('P06', 'Quần short', NULL, 200000),     -- NULL size
('P07', 'Áo polo', 'M', 300000),
('P08', 'Áo len', NULL, 400000),         -- NULL size
('P09', 'Quần jogger', 'XL', -150000),   -- giá âm
('P10', 'Áo ba lỗ', 'M', 120000);

-- cập nhật giá sản phẩm P02 
update products
set price= 400000
where product_id= 'P02';

-- tăng giá toàn bộ sản phẩm lên 10%
update products
set price= price * 1.1;

-- xóa sản phẩm P03 
delete from products
where product_id= 'P03';

-- xóa các sản phẩm có giá trị null và có giá tiền bé hơn hoặc bằng 0
delete from products
where product_size is null
or price <= 0;

-- xem toàn bộ sản phẩm 
select * from products;

-- in nhãn sản phẩm 
select product_name, product_size from products;

-- tìm sản phẩm có giá lớn hơn 300000
select * from products where price > 300000;