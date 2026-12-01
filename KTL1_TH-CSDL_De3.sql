create database QL_RAPPHIM
use QL_RAPPHIM
drop table VE
drop table SUATCHIEU
drop table PHONGCHIEU
drop table PHIM
--Câu 1
create table PHIM(
	MaPhim char(10) not null,
	TenPhim nvarchar(100),
	TheLoai nvarchar(50),
	ThoiLuong float,
	NamSX int,
	constraint PK_MAPHIM primary key(MaPhim)
);

create table PHONGCHIEU(
	MaPhong char(10) not null,
	TenPhong nvarchar(100),
	LoaiPhong nvarchar(50),
	SoGhe int,
	constraint PK_PHONGCHIEU primary key(MaPhong)
);

create table SUATCHIEU(
	MaSuat char(10) not null,
	MaPhim char(10),
	MaPhong char(10),
	NgayChieu date,
	GioChieu time,
	GiaVe float,
	constraint PK_SUATCHIEU primary key(MaSuat),
	constraint FK_SUATCHIEU_PHIM foreign key(MaPhim) references PHIM(MaPhim),
	constraint FK_SUATCHIEU_PHONGCHIEU foreign key(MaPhong) references PHONGCHIEU(MaPhong)
);

create table VE(
	MaVe char(10) not null,
	MaSuat char(10),
	ViTriGhe char(20),
	LoaiVe nvarchar(50),
	NgayBan date,
	constraint PK_VE primary key(MaVe),
	constraint FK_VE_SUATCHIEU foreign key(MaSuat) references SUATCHIEU(MaSuat)
);

--Câu 2 (CLO1.1) 1.0 điểm:
--Nhập liệu mỗi bảng ít nhất 3 dòng dữ liệu 
--(đúng dữ liệu thực hiện các yêu cầu các câu 3,4, 5)
INSERT INTO PHIM (MaPhim, TenPhim, TheLoai, ThoiLuong, NamSX) VALUES 
('P01', N'Doraemon: Nobita và Bản giao hưởng Địa Cầu', N'Hoạt hình', 115, 2024),
('P02', N'Kung Fu Panda 4', N'Hoạt hình', 94, 2024),
('P03', N'Lật Mặt 7: Một Điều Ước', N'Gia đình', 138, 2024),
('P04', N'Mai', N'Tâm lý', 131, 2024),
('P05', N'Dune: Hành Tinh Cát - Phần 2', N'Khoa học viễn tưởng', 166, 2024),
('P06', N'Godzilla x Kong: Đế Chế Mới', N'Khoa học viễn tưởng', 115, 2024),
('P07', N'Con Nhót Mót Chồng', N'Hài', 105, 2023),
('P08', N'Inside Out 2', N'Hoạt hình', 96, 2024),
('P09', N'Deadpool & Wolverine', N'Hành động', 128, 2024),
('P10', N'Despicable Me 4', N'Hoạt hình', 95, 2024),
('P11', N'Bộ Tứ Báo Thủ', N'Hài', 120, 2025),
('P12', N'Avatar 3', N'Khoa học viễn tưởng', 190, 2025),
('P13', N'Moana 2', N'Hoạt hình', 100, 2024),
('P14', N'Joker: Folie à Deux', N'Tâm lý', 138, 2024),
('P15', N'Transformers One', N'Hoạt hình', 104, 2024),
('P16', N'Venom 3: Kẻ Cuối Cùng', N'Hành động', 109, 2024),
('P17', N'Chị Dâu', N'Gia đình', 110, 2024),
('P18', N'Cám', N'Kinh dị', 105, 2024),
('P19', N'Interstellar', N'Khoa học viễn tưởng', 169, 2014),
('P20', N'Tây Du Ký: Đại Náo Thiên Cung', N'Hoạt hình', 90, 2024);

INSERT INTO PHONGCHIEU (MaPhong, TenPhong, LoaiPhong, SoGhe) VALUES 
('PC01', N'Phòng 1', N'2D', 100),
('PC02', N'Phòng 2', N'3D', 120),
('PC03', N'Phòng 3', N'IMAX', 150),
('PC04', N'Phòng 4', N'2D', 80),
('PC05', N'Phòng 5', N'3D', 100),
('PC06', N'Phòng VIP 1', N'2D', 50),
('PC07', N'Phòng VIP 2', N'3D', 50),
('PC08', N'Phòng 6', N'2D', 120),
('PC09', N'Phòng 7', N'2D', 100),
('PC10', N'Phòng 8', N'3D', 120),
('PC11', N'Phòng 9', N'IMAX', 200),
('PC12', N'Phòng 10', N'2D', 80),
('PC13', N'Phòng 11', N'3D', 100),
('PC14', N'Phòng 12', N'2D', 90),
('PC15', N'Phòng 13', N'2D', 100),
('PC16', N'Phòng 14', N'3D', 110),
('PC17', N'Phòng 15', N'2D', 80),
('PC18', N'Phòng 16', N'IMAX', 150),
('PC19', N'Phòng 17', N'2D', 100),
('PC20', N'Phòng 18', N'3D', 120);

INSERT INTO SUATCHIEU (MaSuat, MaPhim, MaPhong, NgayChieu, GioChieu, GiaVe) VALUES 
('SC01', 'P01', 'PC01', '2026-11-15', '09:00:00', 80000),
('SC02', 'P02', 'PC02', '2026-11-15', '10:30:00', 100000), -- Suất sáng, phòng 3D
('SC03', 'P05', 'PC03', '2026-11-15', '14:00:00', 150000),
('SC04', 'P03', 'PC04', '2026-11-15', '18:00:00', 90000),
('SC05', 'P08', 'PC05', '2026-11-15', '11:00:00', 100000), -- Suất sáng
('SC06', 'P01', 'PC02', '2026-11-16', '20:00:00', 100000),
('SC07', 'P06', 'PC11', '2026-11-17', '19:30:00', 180000),
('SC08', 'P04', 'PC01', '2026-11-18', '21:00:00', 85000),
('SC09', 'P09', 'PC03', '2026-11-19', '15:00:00', 150000),
('SC10', 'P10', 'PC06', '2026-11-20', '08:30:00', 120000), -- Suất sáng
('SC11', 'P12', 'PC11', '2026-12-20', '22:00:00', 200000),
('SC12', 'P13', 'PC07', '2026-12-21', '13:00:00', 130000),
('SC13', 'P14', 'PC08', '2026-12-22', '16:30:00', 90000),
('SC14', 'P15', 'PC09', '2026-12-23', '09:15:00', 85000),
('SC15', 'P16', 'PC10', '2026-12-24', '19:00:00', 110000),
('SC16', 'P17', 'PC12', '2026-12-25', '20:45:00', 85000),
('SC17', 'P18', 'PC13', '2026-12-26', '22:30:00', 95000),
('SC18', 'P19', 'PC14', '2026-12-27', '11:15:00', 80000),
('SC19', 'P20', 'PC15', '2026-12-28', '10:00:00', 90000),
('SC20', 'P01', 'PC16', '2026-12-29', '17:00:00', 100000);

INSERT INTO VE (MaVe, MaSuat, ViTriGhe, LoaiVe, NgayBan) VALUES 
('V01', 'SC01', 'A1', N'Người lớn', '2026-11-14'),
('V02', 'SC01', 'A2', N'HSSV', '2026-11-14'),
('V03', 'SC02', 'B5', N'Người lớn', '2026-11-14'),
('V04', 'SC03', 'C1', N'Người lớn', '2026-11-15'), -- Suất SC03
('V05', 'SC03', 'C2', N'HSSV', '2026-11-15'),
('V06', 'SC03', 'C3', N'Người lớn', '2026-11-15'),
('V07', 'SC04', 'D1', N'HSSV', '2026-11-15'),
('V08', 'SC05', 'A5', N'Người lớn', '2026-11-14'),
('V09', 'SC06', 'A1', N'Người lớn', '2026-11-15'),
('V10', 'SC07', 'B10', N'Người lớn', '2026-11-16'),
('V11', 'SC08', 'C5', N'HSSV', '2026-11-17'),
('V12', 'SC09', 'D8', N'Người lớn', '2026-11-18'),
('V13', 'SC10', 'A3', N'HSSV', '2026-11-19'),
('V14', 'SC11', 'E1', N'Người lớn', '2026-12-19'),
('V15', 'SC12', 'A1', N'HSSV', '2026-12-20'),
('V16', 'SC13', 'B2', N'Người lớn', '2026-12-21'),
('V17', 'SC14', 'C3', N'HSSV', '2026-12-22'),
('V18', 'SC15', 'D4', N'Người lớn', '2026-12-23'),
('V19', 'SC16', 'A5', N'HSSV', '2026-12-24'),
('V20', 'SC17', 'B6', N'Người lớn', '2026-12-25');

select * from PHIM
select * from PHONGCHIEU
select * from SUATCHIEU
select * from VE
INSERT INTO PHIM (MaPhim, TenPhim, TheLoai, ThoiLuong, NamSX) VALUES 
('P21', N'Hành tinh Khỉ: Vương quốc mới', N'Hành động', 145, 2024),
('P22', N'Cuộc chiến Hành tinh Cát', N'Khoa học viễn tưởng', 155, 2024),
('P23', N'Hành tinh Xanh: Sự sống cuối cùng', N'Khoa học viễn tưởng', 120, 2025);
INSERT INTO SUATCHIEU (MaSuat, MaPhim, MaPhong, NgayChieu, GioChieu, GiaVe) VALUES 
('SC21', 'P21', 'PC02', '2026-11-15', '08:00:00', 120000), -- Phim P21 tại phòng 3D
('SC22', 'P22', 'PC05', '2026-11-15', '10:00:00', 120000), -- Phim P22 tại phòng 3D
('SC23', 'P23', 'PC07', '2026-11-15', '13:30:00', 120000); -- Phim P23 tại phòng 3D
--Câu 3 (CLO1.1) 3.0 điểm:
--Viết lệnh thực hiện các yêu cầu truy vấn sau:
--a. Liệt kê toàn bộ thông tin của các phim thuộc thể loại “Hoạt hình”.
select *
from PHIM p
where p.TheLoai = N'Hoạt hình'
--b. Lập danh sách suất chiếu (tên phim, tên phòng, giờ chiếu, giá vé)
--ngày “15/11/2026” tại phòng loại “3D” của những phim có tên chứa chuỗi “Hành tinh”.
select p.TenPhim, TenPhong, GioChieu, GiaVe
from PHIM p, PHONGCHIEU pc, SUATCHIEU s
where p.MaPhim = s.MaPhim and pc.MaPhong = s.MaPhong and
	NgayChieu = N'2026-11-15' and LoaiPhong = N'3D' and TenPhim like '%Hành tinh%'
--c. Thống kê số vé đã bán của từng phim, thông tin hiển thị gồm: mã phim, 
--tên phim, số vé; chỉ hiển thị các phim bán được từ 2 vé trở lên, 
--sắp xếp theo số vé giảm dần.
select p.MaPhim, p.TenPhim,  COUNT(v.MaVe) as SoVe
from PHIM p, SUATCHIEU s, VE v
where p.MaPhim = s.MaPhim and v.MaSuat = s.MaSuat
group by p.MaPhim, p.TenPhim
having COUNT(*) >= 2
order by SoVe desc

--Câu 4 (CLO2) 2.0 điểm:
--Tạo View hiển thị các thông tin sau: mã vé, tên phim, tên phòng, loại phòng, ngày chiếu, 
--giờ chiếu, vị trí ghế, loại vé, giá vé của những vé thuộc các suất chiếu ngày “15/11/2026”.
create view VIEW_SUAT_CHIEU_15112026
as
	select MaVe, TenPhim, TenPhong, LoaiPhong, NgayChieu, GioChieu, ViTriGhe, LoaiVe, GiaVe
	from VE v, PHIM p, PHONGCHIEU pc, SUATCHIEU s
	where v.MaSuat = s.MaSuat and p.MaPhim = s.MaPhim and
			pc.MaPhong = s.MaPhong 
			and NgayChieu = N'2026-11-15'
select * from VIEW_SUAT_CHIEU_15112026


--Câu 5 (CLO3) 2.0 điểm:
--Sau một thời gian vận hành, rạp yêu cầu các thay đổi:
-- -Cần lưu thêm nhãn phân loại độ tuổi (P, T13, T16, T18)của từng phim; 
-- gán nhãn “T13” cho các phim thể loại “Khoa học viễn tưởng” và 
-- nhãn “P” cho các phim “Hoạt hình”.
alter table PHIM
add DoTuoi char(20)

update PHIM
set DoTuoi = 'T13'
where TheLoai = N'Khoa học viễn tưởng' 


update PHIM
set DoTuoi = 'P'
where TheLoai = N'Hoạt hình' 
-- Chương trình khuyến mãi “suất sáng”: giảm 20% giá vé cho các suất chiếu bắt đầu trước 12 giờ.
update SUATCHIEU
set GiaVe = GiaVe * 0.8 
where GioChieu < '12:00:00'
-- Rạp mở phòng chiếu mới có ghế đánh số hai chữ số (A10, B12, ...)
--nhưng cột vị trí ghế hiện chỉ chứa 2 ký tự; sau khi xử lý, 
--thêm một vé ghế “A10” cho suất chiếu “SC03”.

alter table VE
alter column ViTriGhe char(10)

insert into VE values
('V21', 'SC03', 'A10', N'HSSV', '2026-12-1')