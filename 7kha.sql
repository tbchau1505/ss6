create database 7kha;

create table nhat_ki(
nhat_ki_id int primary key,
nhat_ki_nguoi_dung int,
nhat_ki_bai_viet int,
nhat_ki_chuyen_muc varchar (100),
nhat_ki_thoi_gian_doc_giay int,
nhat_ki_ngay_ghi_nhat_ki date
);

insert into nhat_ki
values
(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

