
-- Dữ liệu bóng đá
create table doi_bong(
	ma_doi_bong char(15) not null primary key,
    	ten_doi_bong varchar(100) not null unique
);

create table tt_thi_dau(
	ma_tran_dau serial primary key,
    	ngay_thi_dau date,
    	ma_doi_bong char(15),
    	so_ban_thang int check(so_ban_thang>=0),
    	so_ban_thua int check(so_ban_thua>=0),
    	diem int check(diem>=0 and diem<=3)
);

insert into doi_bong(ma_doi_bong,ten_doi_bong) values
('MU','Manchester United'),
('ARS','Arsenal'),
('LIV','Liverpool');

insert into doi_bong(ma_doi_bong,ten_doi_bong) values
('NEW', 'Newcastle United');

insert into tt_thi_dau(ngay_thi_dau,ma_doi_bong,so_ban_thang,so_ban_thua) values
('2025-10-22','MU',3,1),
('2025-10-22','ARS',1,3),
('2025-10-30','MU',2,2),
('2025-10-30','LIV',2,2),
('2025-11-10','ARS',0,2),
('2025-11-10','LIV',2,0);

select * from tt_thi_dau;

-- Cập nhật cột điểm trong bảng tt_thi_dau cho các đội bong
-- Cách tính: số bàn thắng>số bàn thua: 3 điểm
-- số bàn thắng = số bàn thua: 1 điểm
-- số bàn thắng < số bàn thua: 0 điểm
update tt_thi_dau set diem = case when so_ban_thang>so_ban_thua then 3
when so_ban_thang<so_ban_thua then 0
when so_ban_thang=so_ban_thua then 1 end;

-- Truy vấn để lấy thông tin 2 trận thắng trong bảng trên: Mã trận đấu, mã đội, tên đội, số bàn thắng, số bàn thua.
-- asc: ascending -> Tăng dần;  desc: descending -> Giảm dần
select m.ma_tran_dau, m.ma_doi_bong, t.ten_doi_bong, m.so_ban_thang, m.so_ban_thua, m.diem
from tt_thi_dau m
join doi_bong t on m.ma_doi_bong = t.ma_doi_bong where diem = 3
order by m.ma_tran_dau asc;

-- Hiển thị thông tin các đội bóng chưa thi đấu trận nào: Mã đội, tên đội.

select t.*, m.*
from doi_bong t full join tt_thi_dau m on t.ma_doi_bong = m.ma_doi_bong
where ma_tran_dau is null;

-- Lấy ra thông tin trận đấu của các đội bóng chỉ thắng hoặc hoà: Mã trận đấu, max đội, tên đội, số bàn thắng, số bàn thua

select m.ma_tran_dau, m.ma_doi_bong, t.ten_doi_bong, m.so_ban_thang, m.so_ban_thua
from tt_thi_dau m
join doi_bong t on m.ma_doi_bong = t.ma_doi_bong
where diem = 3 or diem = 1;

-- Lấy thông tin thi đấu của các đội bóng có phân trang (mỗi trang 3 dữ liệu): Mã đội bóng, tên đội bóng, mã trận đấu, số bàn thắng, số bàn thua, điểm.

select t.ma_doi_bong, t.ten_doi_bong, m.ma_tran_dau, m.so_ban_thang, m.so_ban_thua, m.diem
from tt_thi_dau m
left join doi_bong t on m.ma_doi_bong = t.ma_doi_bong
offset 4 limit 3;

select t.ma_doi_bong, t.ten_doi_bong, m.ma_tran_dau, m.so_ban_thang, m.so_ban_thua, m.diem
from doi_bong t
left join tt_thi_dau m on t.ma_doi_bong = m.ma_doi_bong
offset 4 limit 3;


select m.ma_doi_bong, m.diem from  tt_thi_dau m
where m.diem > (select (avg(diem)) from tt_thi_dau)
join doi_bong t on m.ma_doi_bong = t.ma_doi_bong;
