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

insert into orders(customer_id, order_date, total_amount) values
(1,'2024-12-20',3000),
(2,'2025-01-05',1500),
(1,'2025-02-10',2500);

insert into orders(customer_id, order_date, total_amount) values
(3,'2025-02-15',4000),
(4,'2025-03-01',800);

insert into order_items (order_id, product_name, quantity, price) values
(1,1,2,1500),
(2,2,1,1500),
(3,3,5,500),
(4,2,4,1000);

insert into order_items (order_id, product_name, quantity, price) values
(5,3,8,800);

-- Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng:
-- Chỉ hiển thị khách hàng có tổng doanh thu > 2000
-- Dùng ALIAS: total_revenue và order_count

select c.customer_name, count(*) as order_count, sum(o.total_amount) as total_revenue from orders o
join customers c on o.customer_id = c.customer_id
group by c.customer_name
having sum(total_amount) > 2000;

-- Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
-- Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó

select c.customer_name from customers c
join orders o on c.customer_id = o.customer_id
where total_amount > (select avg(total_amount) as avg_amount from orders);

-- Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất
select c.city, sum(o.total_amount) as total_revenue from customers c
join orders o on c.customer_id = o.customer_id
group by c.city
having sum(o.total_amount) >= ALL (
    -- Truy vấn con lấy ra danh sách tổng doanh thu của tất cả thành phố
    SELECT SUM(o2.total_amount)
    FROM customers c2
    JOIN orders o2 ON c2.customer_id = o2.customer_id
    GROUP BY c2.city
);

--(Mở rộng) Hãy dùng INNER JOIN giữa customers, orders, order_items để hiển thị chi tiết:
--Tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu

select c.customer_name, c.city, sum(o.total_amount) as total_spend, count(ot.item_id) from customers c
join orders o on c.customer_id = o.customer_id
join order_items ot on o.order_id = ot.order_id
group by c.customer_name, c.city;