create table products (
product_id serial primary key,
product_name varchar(50),
category varchar(40)
);

create table orders(
order_id int primary key,
product_id int references products(product_id),
quantity int,
total_price float
);

insert into products(product_name, category) values
('Laptop Dell', 'Electronics'),
('iPhone 15', 'Electronics'),
('Bàn học gỗ', 'Furniture'),
('Ghế xoay', 'Furniture');

select * from products;

insert into orders(order_id, product_id, quantity, total_price) values
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

select * from orders;

-- Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) 
-- và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
-- Đặt bí danh cột như sau:
-- total_sales cho tổng doanh thu
-- total_quantity cho tổng số lượng
select p.category, sum(o.quantity) as total_quantity, sum(o.total_price) as total_sales
from orders o
left join products p on o.product_id = p.product_id
group by p.category;

-- Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
select p.category, sum(o.quantity) as total_quantity, sum(o.total_price) as total_sales
from orders o
left join products p on o.product_id = p.product_id
group by p.category
having sum(o.total_price)>2000;

-- Sắp xếp kết quả theo tổng doanh thu giảm dần
select p.category, sum(o.quantity) as total_quantity, sum(o.total_price) as total_sales
from orders o
left join products p on o.product_id = p.product_id
group by p.category
order by total_sales desc;