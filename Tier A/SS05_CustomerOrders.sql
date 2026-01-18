CREATE TABLE customers (
customer_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100),
city VARCHAR(50)
);
CREATE TABLE orders (
order_id SERIAL PRIMARY KEY,
customer_id INT REFERENCES customers(customer_id),
order_date DATE,
total_amount NUMERIC (10,2)
);
CREATE TABLE order_items (
item_id SERIAL PRIMARY KEY,
order_id INT REFERENCES orders (order_id),
product_name VARCHAR(100),
quantity INT,
price NUMERIC (10,2)
);

insert into customers (customer_name,city) values
('Nguyễn Văn A','Hà Nội'),
('Trần Thị B','Đà Nẵng'),
('Lê Văn C','Hồ Chí Minh'),
('Phạm Thị D','Hà Nội');

insert into customers (customer_name,city) values
('Vũ Văn E', 'Hải Phòng');

insert into orders(customer_id, order_date, total_amount) values
(1,'2024-12-20',3000),
(2,'2025-01-05',1500),
(1,'2025-02-10',2500);

insert into orders(customer_id, order_date, total_amount) values
(3,'2025-02-15',4000),
(4,'2025-03-01',800);

insert into orders(customer_id, order_date, total_amount) values
(4, '2025-04-01', 3800);

insert into order_items (order_id, product_name, quantity, price) values
(1,1,2,1500),
(2,2,1,1500),
(3,3,5,500),
(4,2,4,1000);

insert into order_items (order_id, product_name, quantity, price) values
(5,3,8,800);

-- ALIAS:
-- Hiển thị danh sách tất cả các đơn hàng với các cột:
-- Tên khách (customer_name)
-- Ngày đặt hàng (order_date)
-- Tổng tiền (total_amount)
select c.customer_name, o.order_date, o.total_amount
from orders o
join customers c on o.customer_id = c.customer_id;

-- Aggregate Functions:
-- Tính các thông tin tổng hợp:
-- Tổng doanh thu (SUM(total_amount))
-- Trung bình giá trị đơn hàng (AVG(total_amount))
-- Đơn hàng lớn nhất (MAX(total_amount))
-- Đơn hàng nhỏ nhất (MIN(total_amount))
-- Số lượng đơn hàng (COUNT(order_id))

select sum(total_amount) from orders;
select avg(total_amount) from orders;
select max(total_amount) from orders;
select min(total_amount) from orders;
select count(order_id) from orders;

-- GROUP BY / HAVING:
-- Tính tổng doanh thu theo từng thành phố
-- chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
select c.city, sum(o.total_amount) as total_spend from customers c
left join orders o on c.customer_id = o.customer_id
group by city
having sum(o.total_amount) > 10000;

-- JOIN:
-- Liệt kê tất cả các sản phẩm đã bán, kèm:
-- Tên khách hàng
-- Ngày đặt hàng
-- Số lượng và giá
-- (JOIN 3 bảng customers, orders, order_items)

select ot.product_name, c.customer_name, o.order_date, ot.quantity, ot.price from orders o
join order_items ot on o.order_id = ot.order_id
join customers c on c.customer_id = o.customer_id;

-- Tìm tên khách hàng có tổng doanh thu cao nhất.
-- Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
select max(total_spend) from (
select c.customer_name, sum(o.total_amount) as total_spend from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_name
) as max_total_spend;

-- UNION và INTERSECT:
-- Dùng UNION để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
-- Dùng INTERSECT để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
select city from (select c.city, c.customer_id from customers c) as city
union
select city from (select c.city, o.order_id from orders o
join customers c on o.customer_id = c.customer_id) as city2;

select city from (select c.city, c.customer_id from customers c) as city
intersect
select city from (select c.city, o.order_id from orders o
join customers c on o.customer_id = c.customer_id) as city2;
