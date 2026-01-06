create database session07_ex05;
use session07_ex05;

create table customers(
	customer_id int auto_increment primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique
);

create table orders(
	id int auto_increment primary key,
    customer_id int not null,
    order_date date default (current_date()),
    total_amount decimal(10,2) check (total_amount>= 0),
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

insert into customers (full_name, email) values
('Hoàng Văn Long', 'long.hoang@gmail.com'),
('Nguyễn Thị Mai', 'mai.nguyen@gmail.com'),
('Trịnh Quốc Tuấn', 'tuan.trinh@gmail.com'),
('Phan Thanh Tùng', 'tung.phan@gmail.com'),
('Đỗ Mỹ Linh', 'linh.do@gmail.com');

insert into orders (customer_id, order_date, total_amount) values
(1, '2025-01-05', 3500000.00),
(2, '2025-01-06', 7200000.00),
(3, '2025-01-07', 1500000.00),
(4, '2025-01-08', 9800000.00),
(5, '2025-01-09', 4200000.00),
(6, '2025-01-10', 12500000.00),
(7, '2025-01-11', 2600000.00);

insert into orders (customer_id, order_date, total_amount) values
(10, '2025-01-12', 5400000.00),
(1, '2025-01-13', 3100000.00),
(2, '2025-01-14', 8700000.00),
(1, '2025-01-15', 4600000.00),
(1, '2025-01-16', 10200000.00);

select * from customers where customer_id in 
(select customer_id from orders
group by  customer_id
having SUM(total_amount) = 
(select MAX(total_sum) from 
(select SUM(total_amount) as total_sum from orders
group by customer_id) as total_amount));