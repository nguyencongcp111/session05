CREATE TABLE departments (
dept_id SERIAL PRIMARY KEY,
dept_name VARCHAR(100)
);

CREATE TABLE employees (
emp_id SERIAL PRIMARY KEY,
emp_name VARCHAR(100),
dept_id INT REFERENCES departments (dept_id),
salary NUMERIC(10,2),
hire_date DATE
);

CREATE TABLE projects (
project_id SERIAL PRIMARY KEY,
project_name VARCHAR(100),
dept_id INT REFERENCES departments (dept_id)
);

insert into departments(dept_name) values
('CNTT'),
('Kế toán'),
('QL Nhân sự'),
('Marketing');

insert into employees (emp_name, dept_id, salary, hire_date) values
('Nguyễn Thế Anh', '1', '12000000', '1-7-2024'),
('Phùng Thanh Độ', '1', '8000000', '9-10-2025'),
('Đào Ngọc Anh', '2', '14000000', '3-10-2023'),
('Vũ Đức Long', '1', '7000000', '12-10-2025'),
('Cao Thế Sơn', '3', '10000000', '2-3-2025'),
('Nguyễn Minh Thảo', '4', '12000000', '3-1-2024'),
('Phan Tấn Trung', '4', '11000000', '3-3-2024'),
('Đỗ Đức Hoàng', '1', 25000000, '3-10-2021'),
('Vũ Hồng Quân', '1', 22000000, '1-3-2022'),
('Lê Anh Thư', 2, 18000000, '2-3-2025'),
('Nguyễn Thanh Nhật', 3, 21000000, '2-7-2022'),
('Lê Thanh Nguyên', '1', 30000000, '2-1-2020');

insert into projects (project_name, dept_id) values
('Phát triển ứng dụng', '1'),
('Khảo sát thị trường', '4');

-- ALIAS:
-- Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
-- dùng bí danh bảng ngắn (employees as e,departments as d).

select e.emp_name, d.dept_name, e.salary from employees e
join departments d on e.dept_id = d.dept_id;

-- Aggregate Functions:
-- Tính:
-- Tổng quỹ lương toàn công ty
-- Mức lương trung bình
-- Lương cao nhất, thấp nhất
-- Số nhân viên

select sum(salary) from employees;
select avg(salary) from employees;
select min(salary), max(salary) from employees;
select count(*) from employees;

-- GROUP BY / HAVING:
-- Tính mức lương trung bình của từng phòng ban
-- chỉ hiển thị những phòng ban có lương trung bình > 15.000.000

select d.dept_name, avg(e.salary) from departments d
join employees e on d.dept_id = e.dept_id
group by dept_name
having avg(e.salary) > 15000000;

-- JOIN:
-- Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
select p.project_name, d.dept_name, e.emp_name from employees e
join departments d on e.dept_id = d.dept_id
join projects p on e.dept_id = p.dept_id;

-- Subquery:
-- Tìm nhân viên có lương cao nhất trong mỗi phòng ban
-- Gợi ý: Subquery lồng trong WHERE salary = (SELECT MAX(...))
select emp_name from employees where salary = (select max(salary) from employees);

-- UNION và INTERSECT:
-- UNION: Liệt kê danh sách tất cả các phòng ban có nhân viên hoặc có dự án
-- INTERSECT: Liệt kê các phòng ban vừa có nhân viên vừa có dự án
select dept_name from departments d
join projects p on d.dept_id = p.dept_id
union
select dept_name from departments d
join employees e on d.dept_id = e.dept_id;

select dept_name from departments d
join projects p on d.dept_id = p.dept_id
intersect
select dept_name from departments d
join employees e on d.dept_id = e.dept_id;