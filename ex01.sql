create database session07_ex01;
use session07_ex01;

create table customers(
	customer_id int auto_increment primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique
);

create table orders(
	order_id int auto_increment primary key,
	customer_id int not null,
    order_date date default (current_date()),
    total_amount decimal(10,2) check (total_amount >= 0),
    foreign key (customer_id) references customers(customer_id)
);

insert into customers (full_name, email) values
('Nguyễn Văn An', 'an.nguyen@gmail.com'),
('Trần Thị Bình', 'binh.tran@gmail.com'),
('Lê Hoàng Cường', 'cuong.le@gmail.com'),
('Phạm Minh Đức', 'duc.pham@gmail.com'),
('Võ Thị Hạnh', 'hanh.vo@gmail.com'),
('Đặng Quốc Khánh', 'khanh.dang@gmail.com'),
('Bùi Ngọc Lan', 'lan.bui@gmail.com');

insert into orders (customer_id, order_date, total_amount) values
(1, '2025-01-05', 3500000.00),
(2, '2025-01-06', 7200000.00),
(3, '2025-01-07', 1500000.00),
(4, '2025-01-08', 9800000.00),
(5, '2025-01-09', 4200000.00),
(6, '2025-01-10', 12500000.00),
(7, '2025-01-11', 2600000.00);

select customer_id, full_name, email from customers 
where customer_id in (select distinct customer_id from orders);