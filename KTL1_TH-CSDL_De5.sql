create database QL_BENHVIEN
use QL_BENHVIEN

--Câul(CL01) 2 điểm:
--Viết lệnh tạo cơ sở dữ liệu trên gồm tạo bảng có khóa chính, khóa ngoại
create table BenhNhan(
	MaBN char(10) not null,
	HoTen nvarchar(100),
	NgaySinh date,
	GioiTinh nchar(10),
	constraint PK_BENHNHAN primary key(MaBN)
);
create table BacSi(
	MaBS char(10) not null,
	TenBS nvarchar(100),
	ChuyenKhoa nvarchar(100),
	constraint PK_BACSI primary key(MaBS)
);
create table PhongKham(
	MaPK char(10) not null,
	TenPK nvarchar(100),
	DiaChi nvarchar(100),
	constraint PK_PHONGKHAM primary key(MaPK)
);

create table PhieuKham(
	MaPhieu char(10) not null,
	MaBN char(10),
	MaBS char(10),
	MaPK char(10),
	NgayKham date,
	ChuanDoan nvarchar(100),
	NgayTaiKham date,
	constraint PK_PHIEUKHAM primary key(MaPhieu),
	constraint FK_PHIEUKHAM_BENHNHAN foreign key(MaBN) references BenhNhan(MaBN),
	constraint FK_PHIEUKHAM_BACSI foreign key(MaBS) references BacSi(MaBS),
	constraint FK_PHIEUKHAM_PHONGKHAM foreign key(MaPK) references PhongKham(MaPK)
);
--Câu 2 (CLO 1) 1 điểm:
--Nhập liệu mỗi bảng ít nhất 3 dòng dữ liệu (đúng dữ liệu thực hiện các yêu cầu truy vấn)
INSERT INTO BenhNhan (MaBN, HoTen, NgaySinh, GioiTinh) VALUES
('BN01', N'Nguyễn Thị Hoa', '1990-05-15', N'Nữ'),
('BN02', N'Trần Văn Hùng', '1985-08-20', N'Nam'),
('BN03', N'Lê Thị Hoa', '2000-12-01', N'Nữ'),
('BN04', N'Phạm Minh Anh', '1995-03-10', N'Nữ'),
('BN05', N'Vũ Đức Bình', '1978-11-25', N'Nam');
-- Thêm 3 bệnh nhân nữ có tên chứa chữ "Hòa"
INSERT INTO BenhNhan (MaBN, HoTen, NgaySinh, GioiTinh) VALUES
('BN07', N'Nguyễn Thị Hòa', '1992-04-12', N'Nữ'),
('BN08', N'Trần Thanh Hòa', '1988-09-30', N'Nữ'),
('BN09', N'Phạm Minh Hòa', '2001-01-15', N'Nữ'),
('BN10', N'Phạm Minh Hòa Bình', '1998-01-15', N'Nam');
INSERT INTO BacSi (MaBS, TenBS, ChuyenKhoa) VALUES
('BS01', N'Nguyễn Văn A', N'Nội tổng quát'),
('BS02', N'Trần Thị B', N'Nhi khoa'),
('BS03', N'Lê Hoàng C', N'Da liễu'),
('BS04', N'Phạm Văn D', N'Tim mạch'),
('BS05', N'Hoàng Thị E', N'Sản phụ khoa');

INSERT INTO PhongKham (MaPK, TenPK, DiaChi) VALUES
('PK01', N'Phòng khám Đa khoa 1', N'123 Lê Lợi, Q1, TP.HCM'),
('PK02', N'Phòng khám Nhi 2', N'456 Nguyễn Trãi, Q5, TP.HCM'),
('PK03', N'Phòng khám Da liễu 3', N'789 Cách Mạng Tháng 8, Q3, TP.HCM'),
('PK04', N'Phòng khám Tim mạch 4', N'101 Điện Biên Phủ, Q10, TP.HCM'),
('PK05', N'Phòng khám Sản 5', N'202 Võ Văn Tần, Q3, TP.HCM');

INSERT INTO PhieuKham (MaPhieu, MaBN, MaBS, MaPK, NgayKham, Chuandoan, Ngaytaikham) VALUES
('PK001', 'BN01', 'BS01', 'PK01', '2025-09-15', N'Cảm cúm', '2025-09-20'),
('PK002', 'BN02', 'BS02', 'PK02', '2025-09-18', N'Viêm họng', NULL),
('PK003', 'BN03', 'BS03', 'PK03', '2025-10-20', N'Dị ứng da', '2025-10-27'),
('PK004', 'BN04', 'BS05', 'PK05', '2025-11-20', N'Khám thai định kỳ', '2025-12-20'),
('PK005', 'BN01', 'BS04', 'PK04', '2025-11-21', N'Đau tim nhẹ', NULL);
-- Thêm 11 phiếu khám trong tháng 09/2025 cho phòng khám PK01
-- Để thỏa mãn điều kiện đếm > 10
INSERT INTO PhieuKham (MaPhieu, MaBN, MaBS, MaPK, NgayKham, Chuandoan, Ngaytaikham) VALUES
('PK006', 'BN01', 'BS01', 'PK01', '2025-09-01', N'Khám tổng quát', NULL),
('PK007', 'BN02', 'BS01', 'PK01', '2025-09-02', N'Đau dạ dày', NULL),
('PK008', 'BN03', 'BS01', 'PK01', '2025-09-05', N'Cảm sốt', NULL),
('PK009', 'BN04', 'BS01', 'PK01', '2025-09-07', N'Đau đầu', NULL),
('PK010', 'BN05', 'BS01', 'PK01', '2025-09-10', N'Dị ứng', NULL),
('PK011', 'BN07', 'BS01', 'PK01', '2025-09-12', N'Khám sức khỏe', NULL),
('PK012', 'BN08', 'BS01', 'PK01', '2025-09-15', N'Viêm xoang', NULL),
('PK013', 'BN09', 'BS01', 'PK01', '2025-09-18', N'Đau lưng', NULL),
('PK014', 'BN01', 'BS01', 'PK01', '2025-09-20', N'Tái khám', NULL),
('PK015', 'BN02', 'BS01', 'PK01', '2025-09-25', N'Đau răng', NULL),
('PK016', 'BN03', 'BS01', 'PK01', '2025-09-28', N'Cảm cúm', NULL);
select * from BenhNhan
select * from PhongKham
select * from BacSi
select * from PhieuKham

--Câu 3 (CLO 1) 3 điểm: Thực hiện các câu truy vấn sau:
--a. Liệt kê các bệnh nhân nữ có tên chứa chữ "Hòa".
select *
from BenhNhan
where HoTen like '%Hòa%'
--b. Liệt kê họ tên các bệnh nhân khám bệnh trong ngày 20/11/2025.
select HoTen, NgayKham
from BenhNhan bn, PhieuKham pk
where bn.MaBN = pk.MaBN and NgayKham = '2025-11-20'
--c. Thống kê các phòng khám có số lượng bệnh nhân khám > 10 trong tháng 09/2025.
select phongkham.MaPK, phongkham.TenPK, COUNT(phieukham.MaBN) as SoLuongBenhNhanKham 
from BenhNhan bn, PhongKham phongkham, PhieuKham phieukham
where bn.MaBN = phieukham.MaBN and phongkham.MaPK = phieukham.MaPK
	and MONTH(phieukham.NgayKham) = 9 and YEAR(phieukham.NgayKham) = 2025
group by phongkham.MaPK, phongkham.TenPK
having COUNT(phieukham.MaBN) > 10

--Câu 4(CLO 2) 2 điểm:
--Tạo View hiển thị thông tin Mã phiếu khám, 
--Ngày khám tên bác sĩ khám, tên bệnh nhân, chuẩn đoán
create view HIEN_THI_KHAM_BENH
as
	select phieukham.MaPK, NgayKham, TenBS, HoTen, ChuanDoan
	from PhieuKham phieukham, PhongKham phongkham, BenhNhan bn, BacSi bs
	where phieukham.MaPK = phongkham.MaPK and phieukham.MaBN = bn.MaBN
	and phieukham.MaBS = bs.MaBS

select * from HIEN_THI_KHAM_BENH

--Câu5(CLO3) 2 điểm:
--Phòng khám muốn liên hệ với bệnh nhân qua điện thoại để nhắc lịch khám.
--Yêu cầu: Thêm cột số điện thoại vào bảng BenhNhan và cập nhật dữ liệu.
alter table BenhNhan
add SoDienThoai varchar(10)

update BenhNhan
set SoDienThoai = '0908732246'
where MaBN = 'BN01'

select * from BenhNhan