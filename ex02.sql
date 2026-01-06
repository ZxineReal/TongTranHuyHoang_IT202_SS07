create database session07_ex02;
use session07_ex02;

create table products(
	product_id int auto_increment primary key,
    product_name varchar(255) not null,
    price decimal(10,2) check (price >= 0)
);

create table order_items(
	order_id int auto_increment primary key,
    product_id int not null,
    quantity int check (quantity >= 0),
    foreign key (product_id) references products(product_id)
);

insert into products(product_name, price) values
('Laptop Dell Inspiron', 15000000.00),
('Laptop HP Pavilion', 16500000.00),
('Chuột Logitech', 350000.00),
('Bàn phím cơ Keychron', 2200000.00),
('Màn hình Samsung 24 inch', 4200000.00),
('Tai nghe Sony', 1800000.00),
('USB Sandisk 32GB', 250000.00),
('Ổ cứng SSD 512GB', 2100000.00),
('Webcam Logitech', 1200000.00),
('Loa Bluetooth JBL', 1600000.00);

insert into order_items (product_id, quantity) values
(1, 1),
(1, 2),
(2, 3),
(4, 1),
(4, 2),
(6, 1),
(7, 5),
(8, 2),
(7, 1),
(10, 1);

select * from products 
where product_id in (select product_id from order_items);