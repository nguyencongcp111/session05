CREATE TABLE students (
student_id SERIAL PRIMARY KEY,
full_name VARCHAR(100),
major VARCHAR(50)
);
CREATE TABLE courses (
course_id SERIAL PRIMARY KEY,
course_name VARCHAR(100),
credit INT
);
CREATE TABLE enrollments (
student_id INT REFERENCES students(student_id),
course_id INT REFERENCES courses (course_id),
score NUMERIC (5,2)
);

insert into students (full_name, major) values
('Nguyễn Anh Đức','CNTT'),
('Đặng Anh Kỳ','Ngôn ngữ Anh'),
('Vũ Hồng Thắng','Điện tử'),
('Nguyễn Đức Chiến','CNTT'),
('Đỗ Quang Huy','Điện tử'),
('Vũ Quang Trường','KHMT'),
('Nguyễn Công Minh', 'Cơ điện tử')

insert into courses (course_name, credit) values
('Làm quen với lập trình', 3),
('Triết học Marx-Lenin', 2),
('Toán cao cấp', 2),
('Tiếng Anh', 2)

insert into enrollments (student_id, course_id, score) values
(1,1,3.5),
(4,1,8),
(1,3,7),
(2,2,9.2),
(3,2,6),
(3,3,8),
(2,4,10),
(5,3,9.5),
(6,3,7);

insert into enrollments (student_id, course_id, score) values
(6,1,9),
(7,3,8);

-- ALIAS Liệt kê danh sách sinh viên cùng tên môn học và điểm
-- dùng bí danh bảng ngắn (vd. s, c, e)
-- và bí danh cột như Tên sinh viên, Môn học, Điểm
select s.full_name, c.course_name, e.score from enrollments e
join students s on s.student_id = e.student_id
join courses c on c.course_id = e.course_id;

-- Aggregate Functions:
-- Tính cho từng sinh viên:
-- trung bình
-- Điểm cao nhất
-- Điểm thấp nhất
select s.full_name, avg(e.score), max(e.score), min(e.score) from enrollments e
join students s on e.student_id = s.student_id
group by s.full_name;

-- GROUP BY / HAVING:
-- Tìm ngành học (major) có điểm trung bình cao hơn 7.5
select c.course_name, avg(e.score) from enrollments e
join courses c on e.course_id = c.course_id
group by c.course_name
having avg(e.score) > 7.5;

-- JOIN:
-- Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)
select s.full_name, c.course_name, c.credit, e.score from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id;

-- Subquery:
-- Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
-- Gợi ý: dùng AVG(score) trong subquery
select s.full_name from students s
join enrollments e on s.student_id = e.student_id
where score > (select avg(score) from enrollments e);

-- UNION và INTERSECT:
-- UNION: Danh sách sinh viên có điểm >= 9
-- hoặc đã học ít nhất một môn
-- INTERSECT: Danh sách sinh viên thỏa cả hai điều kiện trên
select s.full_name from students s
join enrollments e on s.student_id = e.student_id group by s.student_id having avg(score) >= 9
union
select s.full_name from students s
join enrollments e on s.student_id = e.student_id group by s.student_id having count(course_id) >= 1;

select s.full_name from students s
join enrollments e on s.student_id = e.student_id group by s.student_id having avg(score) >= 9
intersect
select s.full_name from students s
join enrollments e on s.student_id = e.student_id group by s.student_id having count(course_id) >= 1;