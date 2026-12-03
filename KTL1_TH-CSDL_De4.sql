create database QL_KHACHSAN
use QL_KHACHSAN

--Câu 1 (CLO 1) 2 điểm:
--Viết lệnh tạo cơ sở dữ liệu trên gồm tạo bảng có khóa chính, khóa ngoại
create table KhachHang(
	MaKH char(10) not null,
	TenKH nvarchar(100),
	LoaiPhong nvarchar(50),
	SDT varchar(10),
	Phai nchar(10),
	constraint PK_KHACHHANG primary key(MaKH)
);
alter table KhachHang
drop column LoaiPhong
create table Phong(
	MaPhong char(10) not null,
	TenPhong nvarchar(100),
	LoaiPhong nvarchar(100),
	Gia float,
	constraint PK_PHONG primary key(MaPhong)
);

create table NhanVien(
	MaNV char(10) not null,
	TenNV nvarchar(100),
	ChucVu nvarchar(50),
	constraint PK_NHANVIEN primary key(MaNV)
);

create table DatPhong(
	MaDP char(10) not null,
	MaKH char(10),
	MaPhong char(10),
	MaNV char(10),
	NgayNhan date,
	NgayTra date,
	constraint PK_DATPHONG primary key(MaDP),
	constraint FK_DATPHON_KHACHHANG foreign key(MaKH) references KhachHang(MaKH),
	constraint FK_DATPHON_PHONG foreign key(MaPhong) references Phong(MaPhong),
	constraint FK_DATPHON_NHANVIEN foreign key(MaNV) references NhanVien(MaNV)
);

--Câu 2 (CLO 1) 1 điểm:
--Nhập liệu mỗi bảng ít nhất 3 dòng dữ liệu (đúng dữ liệu thực hiện các yêu cầu truy vấn)
INSERT INTO KhachHang (MaKH, TenKH, SDT, Phai) VALUES
('KH01', N'Nguyễn Văn Minh', '0901234567', N'Nam'),
('KH02', N'Trần Thị Minh', '0912345678', N'Nữ'),
('KH03', N'Lê Hoàng Nam', '0987654321', N'Nam'),
('KH04', N'Phạm Minh Anh', '0905556667', N'Nữ'),
('KH05', N'Vũ Đức Bình', '0933334444', N'Nam');

INSERT INTO Phong (MaPhong, TenPhong, LoaiPhong, Gia) VALUES
('P01', N'Phòng 101', N'Đơn', 500000),
('P02', N'Phòng 102', N'Đơn', 500000),
('P03', N'Phòng 201', N'Đôi', 800000),
('P04', N'Phòng 202', N'Đôi', 800000),
('P05', N'Phòng VIP 1', N'VIP', 1500000);

INSERT INTO NhanVien (MaNV, TenNV, ChucVu) VALUES
('NV01', N'Nguyễn Thị Lễ Tân', N'Lễ tân'),
('NV02', N'Trần Văn Quản Lý', N'Quản lý'),
('NV03', N'Lê Thị Buồng Phòng', N'Tạp vụ'),
('NV04', N'Phạm Văn Bảo Vệ', N'Bảo vệ'),
('NV05', N'Hoàng Thị Kế Toán', N'Kế toán');

INSERT INTO DatPhong (MaDP, MaKH, MaPhong, MaNV, NgayNhan, NgayTra) VALUES
('DP01', 'KH01', 'P01', 'NV01', '2026-11-15', '2026-11-18'), -- Minh đặt 1 phòng
('DP02', 'KH02', 'P03', 'NV01', '2026-11-20', '2026-11-22'),
('DP03', 'KH01', 'P05', 'NV02', '2026-11-25', '2026-11-28'), -- Minh đặt thêm phòng VIP
('DP04', 'KH03', 'P02', 'NV01', '2026-12-01', '2026-12-03'),
('DP05', 'KH04', 'P04', 'NV02', '2026-12-05', '2026-12-10');

--Câu 3 (CLO 1) 3 điểm: Thực hiện các câu truy
--a. Tìm khách hàng nam có tên chúa “Minh”.
select *
from KhachHang kh
where kh.Phai = N'Nam' and kh.TenKH like '%Minh%'
--b. Liệt kê thông tin đặt phòng, gồm Mã đặt phòng, tên khách, tên phòng, ngày nhận, ngày trå.
select MaDP, kh.TenKH, p.TenPhong, NgayNhan, NgayTra
from DatPhong dt,KhachHang kh, Phong p
where dt.MaKH = kh.MaKH and p.MaPhong = dt.MaPhong
--c. Thống kê số lần đặt phòng của từng khách hàng, sắp xếp giảm dần theo số lượng đặt.
select kh.MaKH, kh.TenKH, COUNT(distinct dt.MaDP) as SoLanDatPhong
from DatPhong dt, KhachHang kh
where kh.MaKH = dt.MaKH
group by kh.MaKH, kh.TenKH
order by SoLanDatPhong desc

--Câu 4 (CLO 2) 2 điểm:
--Tạo View hiển thị thông tin khách hàng và tổng số ngày lưu trú tại khách sạn
create view HIEN_THI_THONG_TIN
as
	select kh.MaKH, kh.TenKH, kh.SDT, SUM(DAY(dt.NgayTra) - DAY(dt.NgayNhan)) as TongSoNgayLuuTru
	from KhachHang kh, DatPhong dt 
	where kh.MaKH = dt.MaKH
	group by kh.MaKH, kh.TenKH, kh.SDT
select * from HIEN_THI_THONG_TIN

create view HIEN_THI_THONG_TIN_C2
as
	select kh.MaKH, kh.TenKH, kh.SDT, SUM(DATEDIFF(day,dt.NgayNhan,dt.NgayTra)) as TongSoNgayLuuTru
	from KhachHang kh, DatPhong dt 
	where kh.MaKH = dt.MaKH
	group by kh.MaKH, kh.TenKH, kh.SDT
select * from HIEN_THI_THONG_TIN_C2

--Câu 5 (CLO 3) 2 điểm:
--Khách sạn triển khai chương trình khuyến mãi qua email cho khách hàng thân thiết. 
--Yêu cầu: Thêm cột Email cho bảng Khach Hang và nhập dữ liệu.
alter table KhachHang
add Email varchar(100)
select * from KhachHang

update KhachHang
set Email = 'khanghvapvc@gmail.com'
where MaKH = 'KH01'