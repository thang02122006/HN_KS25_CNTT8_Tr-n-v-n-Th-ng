CREATE DATABASE shopmanager;
USE shopmanager;

CREATE TABLE Categories(
	categories_id int auto_increment primary key,
    categories_name varchar(50) not null
);

CREATE TABLE Products(
	product_id	int auto_increment primary key,
    product_name varchar(50) ,
    price decimal(18,2) ,
    stock int,
    categories_id int,
    foreign key (categories_id) references Categories(categories_id) 
);
-- Thêm dữ liệu 
INSERT INTO Categories(categories_name)
VALUE ('Điện tử') , ('Thời trang');
INSERT INTO Products(product_name , price , stock , categories_id)
VALUE ('iPhone 15' , 25000000 , 10 , 1) , 
	('Samsung S23' , 20000000 , 5 , 1),
    ('Áo sơ mi nam' , 500000 , 50 , 2),
    ('Giày thể thao' , 1200000 , 20 , 2);
    -- Cập nhật
UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';
UPDATE Products 
SET stock = stock + 10
WHERE categories_id = 1;
 -- xóa
 DELETE FROM Products
 WHERE product_id = 4;
 DELETE FROM Products
 WHERE price < 1000000;
 
 SELECT product_name
 FROM Products;

