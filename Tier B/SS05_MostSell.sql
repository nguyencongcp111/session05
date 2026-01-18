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

-- Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
select product_name, total_revenue from (select p.product_name, sum(o.total_price)as total_revenue
from orders o
left join products p on o.product_id = p.product_id
group by p.product_name)
as no1_seller
order by total_revenue desc
limit 1;

-- Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
select p.category, sum(o.quantity) as total_quantity, sum(o.total_price) as total_sales
from orders o
left join products p on o.product_id = p.product_id
group by p.category;

-- Dùng INTERSECT để tìm ra nhóm category có sản phẩm bán chạy nhất (ở câu 1) cũng nằm trong danh sách nhóm có tổng doanh thu lớn hơn 3000
(SELECT p.category 
FROM orders o
left JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.category, p.product_name
ORDER BY SUM(o.quantity) DESC
LIMIT 1)

intersect

(select p.category
from orders o
left join products p on o.product_id = p.product_id
group by p.category having sum(o.total_price) > 3000);
