create database minimart_db;
use minimart_db;

create table customers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(255),
    customer_type enum('normal', 'vip') default 'normal'
);

create table products (
    id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(50),
    price int,
    stock int
);

create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('completed', 'cancelled'),
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    total_price int,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

insert into customers (full_name, phone, address, customer_type) values
('nguyễn văn a', '0900000001', 'hà nội', 'vip'),
('trần thị b', '0900000002', 'hải phòng', 'normal'),
('nguyễn văn c', '0900000003', 'đà nẵng', 'vip'),
('phạm thị d', '0900000004', 'hồ chí minh', 'normal'),
('hoàng văn e', '0900000005', 'hà nội', 'normal'),
('vũ thị f', '0900000006', 'hải phòng', 'normal'),
('đỗ văn g', '0900000007', 'cần thơ', 'normal');

insert into products (product_name, category, price, stock) values
('coca cola', 'nước giải khát', 15000, 50),
('pepsi', 'nước giải khát', 15000, 0),
('trà xanh', 'nước giải khát', 12000, 30),
('nước cam', 'nước giải khát', 20000, 25),
('bánh mì', 'thực phẩm', 20000, 40),
('sữa tươi', 'thực phẩm', 30000, 35),
('táo', 'thực phẩm', 25000, 20),
('nước rửa chén', 'gia dụng', 50000, 15),
('dầu gội', 'gia dụng', 80000, 10),
('kem đánh răng', 'gia dụng', 30000, 20);

insert into orders (customer_id, order_date, status) values
(1, '2024-01-10', 'completed'),
(2, '2024-01-12', 'completed'),
(3, '2024-01-15', 'cancelled'),
(4, '2024-01-18', 'completed'),
(1, '2024-01-20', 'completed');

insert into order_details (order_id, product_id, quantity, total_price) values
(1, 1, 2, 30000),
(1, 5, 1, 20000),
(2, 3, 2, 24000),
(2, 4, 1, 20000),
(3, 2, 1, 15000),
(3, 6, 1, 30000),
(4, 7, 2, 50000),
(4, 8, 1, 50000),
(5, 1, 3, 45000),
(5, 9, 1, 80000),
(5, 10, 2, 60000),
(5, 4, 1, 20000);
-- lấy sản phẩm thuộc danh mục 'nước giải khát'
-- giá từ 10000 đến 50000
-- và còn hàng (stock > 0)
select *
from products
where category = 'drink'
  and price between 10000 and 50000
  and stock > 0;
-- lọc theo họ "nguyễn" (dùng like)
-- hoặc địa chỉ là "hà nội"
select *
from customers
where full_name like 'nguyen%'
   or address = 'ha noi';
-- join orders với customers để lấy tên khách hàng
-- sắp xếp theo ngày mua giảm dần (mới nhất trước)
select 
    o.id as order_id,
    o.order_date,
    o.status,
    c.full_name
from orders o
join customers c on o.customer_id = c.id
order by o.order_date desc;
-- join 4 bảng:
-- customers → orders → order_details → products
-- để lấy đầy đủ thông tin hóa đơn
select 
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price
from customers c
join orders o on c.id = o.customer_id
join order_details od on o.id = od.order_id
join products p on od.product_id = p.id;
-- dùng left join để tìm khách không có đơn hàng
-- nếu o.id is null → chưa từng mua
select *
from customers c
left join orders o on c.id = o.customer_id
where o.id is null;