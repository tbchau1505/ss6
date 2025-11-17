10 files changed
+97
-0
lines changed

 
‎bài 1 ss6.sql‎
+15
Lines changed: 15 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,15 @@
create database QuanLyThuVien;
use QuanLyThuVien;
create table Tacgia(
matacgia int primary key auto_increment,
tentacgia varchar(100) not null,
quoctich varchar(50)
);
create table DocGia(
madocgia int primary key auto_increment,
tendocgia varchar(100) not null,
diachi varchar(255),
sodienthoai varchar(15) unique
);
‎bài 10 ss6.sql‎
+8
Lines changed: 8 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,8 @@
select * from phieumuon
where madocgia = 1 and ngaytra is null;
delete from phieumuon
where madocgia = 1;
delete from docgia 
where madocgia = 1;
‎bài 2 ss6.sql‎
+12
Lines changed: 12 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,12 @@
use QuanLyThuVien;
insert into TacGia(tentacgia, quoctich)  
values ('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
insert into DocGia( tendocgia, diachi, sodienthoai)
values ('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
‎bài 3 ss6.sql‎
+6
Lines changed: 6 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,6 @@
select * from TacGia
where quoctich like 'Việt Nam';
select * from DocGia 
where diachi like '%Hà Nội';
select tendocgia,sodienthoai
from docgia;
‎bài 4 ss6.sql‎
+5
Lines changed: 5 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,5 @@
update docgia
set diachi = '200 Đường XYZ, TP.Thủ Đức'
where madocgia = 2;
delete from tacgia 
where matacgia = 3;
‎bài 5 ss6.sql‎
+13
Lines changed: 13 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,13 @@
create table Sach(
masach int primary key auto_increment,
tensach varchar(200) not null,
namxuatban int,
matacgia int,
foreign key(matacgia) references tacgia(matacgia)
);
insert into Sach(tensach, namxuatban, matacgia)
values ('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
‎bài 6 ss6.sql‎
+6
Lines changed: 6 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,6 @@
select * from sach
where namxuatban >= 1990 and namxuatban <= 2000;
select * from sach
where tensach like 'Harry Potter và Hòn đá Phù thủy'or tensach = 'Harry Potter và Phòng chứa Bí mật';
select * from sach
where matacgia = 1 and namxuatban > 2000;
‎bài 7 ss6.sql‎
+13
Lines changed: 13 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,13 @@
select * from sach
order by namxuatban desc;
select * from docgia
order by tendocgia asc;
create table PhieuMuon(
maphieumuon int primary key auto_increment,
ngaymuon date,
ngaytra date,
madocgia int,
foreign key(madocgia) references docgia(madocgia),
masach int,
foreign key(masach) references sach(masach)
);
‎bài 8 ss6.sql‎
+8
Lines changed: 8 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,8 @@
alter table sach
add column trangthai varchar(50);
update sach
set trangthai = 'conhang'
where namxuatban < 2000;
update sach
set trangthai = 'mới nhập'
where namxuatban > 2000;
‎bài 9 ss6.sql‎
+11
Lines changed: 11 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,11 @@
insert into phieumuon (madocgia, masach, ngaymuon,ngaytra)
value (1,1,'2024-01-10','2024-01-25'),
(1, 2, '2024-03-01', '2024-03-15'),
(5, 5, '2024-04-20', '2024-05-01'),
(2, 3, '2024-02-15', NULL),
(3, 4, '2024-03-05', NULL);
select * from phieumuon
where madocgia = 1;
select * from phieumuon
where ngaytra is null;
