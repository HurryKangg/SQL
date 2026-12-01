CREATE DATABASE QL_GIAIDOIBONG
USE QL_GIAIDOIBONG
DROP TABLE BANTHANG
DROP TABLE TRANDAU
DROP TABLE CAUTHU
DROP TABLE DOIBONG
--Câu 1
CREATE TABLE DOIBONG(
	MaDoi CHAR(10) not null,
	TenDoi nvarchar(100),
	SanNha nvarchar(100),
	HLV nvarchar(100),
	constraint PK_DOIBONG primary key(MaDoi)
);

create table CAUTHU(
	MaCT char(10) not null,
	HoTen nvarchar(100),
	ViTri nvarchar(50),
	SoAo int,
	NamSinh int,
	MaDoi char(10),
	constraint PK_CAUTHU primary key(MaCT),
	constraint FK_CAUTHU_DOIBONG foreign key(MaDoi) references DOIBONG(MaDoi)
);

create table TRANDAU(
	MaTD char(10) not null,
	VongDau int,
	NgayDau date,
	SanDau nvarchar(100),
	constraint PK_TRANDAU primary key(MaTD)
);

create table BANTHANG(
	MaBT char(10) not null,
	MaTD char(10),
	MaCT char(10),
	PhutGhi int,
	LoaiBT nvarchar(100),
	constraint PK_BANTHANG primary key(MaBT),
	constraint FK_BANTHANG_TRANDAU foreign key(MaTD) references TRANDAU(MaTD),
	constraint FK_BANTHANG_CAUTHU foreign key(MaCT) references CAUTHU(MaCT)
);

--Câu 2
-- 3. NHẬP DỮ LIỆU (INSERT)
INSERT INTO DOIBONG (MaDoi, TenDoi, SanNha, HLV) VALUES 
('D01', N'Hà Nội FC', N'Sân Hàng Đẫy', N'Chu Đình Nghiêm'),
('D02', N'Hoàng Anh Gia Lai', N'Sân Pleiku', N'Kiatisuk Senamuang'),
('D03', N'Sông Lam Nghệ An', N'Sân Vinh', N'Nguyễn Đức Thắng'),
('D04', N'Viettel FC', N'Sân Hàng Đẫy', N'Thạch Bảo Khanh'),
('D05', N'Becamex Bình Dương', N'Sân Gò Đậu', N'Lê Huỳnh Đức'),
('D06', N'SHB Đà Nẵng', N'Sân Hòa Xuân', N'Phan Thanh Hùng'),
('D07', N'Thanh Hóa FC', N'Sân Thanh Hóa', N'Nguyễn Thành Công'),
('D08', N'CLB TP.HCM', N'Sân Thống Nhất', N'Vũ Tiến Thành'),
('D09', N'Đông Á Thanh Hóa', N'Sân Thanh Hóa', N'Popov Velizar'),
('D10', N'Hải Phòng FC', N'Sân Lạch Tray', N'Chu Đình Nghiêm'),
('D11', N'Hồng Lĩnh Hà Tĩnh', N'Sân Hà Tĩnh', N'Nguyễn Thành Công'),
('D12', N'Bình Định FC', N'Sân Quy Nhơn', N'Nguyễn Đức Thắng'),
('D13', N'Khánh Hòa FC', N'Sân 19/8 Nha Trang', N'Võ Đình Tân'),
('D14', N'Công An Hà Nội', N'Sân Hàng Đẫy', N'Gong Oh-kyun'),
('D15', N'Thép Xanh Nam Định', N'Sân Thiên Trường', N'Vũ Hồng Việt'),
('D16', N'Quảng Nam FC', N'Sân Tam Kỳ', N'Văn Sỹ Sơn'),
('D17', N'Long An FC', N'Sân Long An', N'Ngô Quang Sang'),
('D18', N'Đồng Tháp FC', N'Sân Cao Lãnh', N'Phạm Công Lộc'),
('D19', N'Cần Thơ FC', N'Sân Cần Thơ', N'Nguyễn Việt Thắng'),
('D20', N'Phú Yên FC', N'Sân Phú Yên', N'Trần Văn Hùng');

INSERT INTO CAUTHU (MaCT, HoTen, ViTri, SoAo, NamSinh, MaDoi) VALUES 
('CT01', N'Nguyễn Văn Quyết', N'Tiền đạo', 10, 1991, 'D01'),
('CT02', N'Nguyễn Công Phượng', N'Tiền đạo', 10, 1995, 'D02'),
('CT03', N'Phan Văn Đức', N'Tiền vệ', 11, 1996, 'D03'),
('CT04', N'Nguyễn Hoàng Đức', N'Tiền vệ', 8, 1998, 'D04'),
('CT05', N'Nguyễn Tiến Linh', N'Tiền đạo', 22, 1997, 'D05'),
('CT06', N'Đỗ Hùng Dũng', N'Tiền vệ', 8, 1993, 'D01'),
('CT07', N'Quế Ngọc Hải', N'Hậu vệ', 3, 1993, 'D03'),
('CT08', N'Bùi Tiến Dũng', N'Hậu vệ', 4, 1995, 'D04'),
('CT09', N'Vũ Văn Thanh', N'Hậu vệ', 17, 1996, 'D02'),
('CT10', N'Nguyễn Tuấn Anh', N'Tiền vệ', 11, 1995, 'D02'),
('CT11', N'Lương Xuân Trường', N'Tiền vệ', 6, 1995, 'D02'),
('CT12', N'Trần Đình Trọng', N'Hậu vệ', 21, 1997, 'D01'),
('CT13', N'Nguyễn Thành Chung', N'Hậu vệ', 15, 1997, 'D01'),
('CT14', N'Nguyễn Phong Hồng Duy', N'Hậu vệ', 7, 1996, 'D02'),
('CT15', N'Trần Minh Vương', N'Tiền vệ', 29, 1995, 'D02'),
('CT16', N'Hà Đức Chinh', N'Tiền đạo', 9, 1997, 'D05'),
('CT17', N'Phạm Tuấn Hải', N'Tiền đạo', 19, 1998, 'D01'),
('CT18', N'Đặng Văn Lâm', N'Thủ môn', 1, 1993, 'D05'),
('CT19', N'Nguyễn Văn Toản', N'Thủ môn', 1, 1999, 'D03'),
('CT20', N'Trần Nguyên Mạnh', N'Thủ môn', 1, 1991, 'D03');

INSERT INTO TRANDAU (MaTD, VongDau, NgayDau, SanDau) VALUES 
('TD01', 1, '2023-10-15', N'Sân Hàng Đẫy'),
('TD02', 1, '2023-10-16', N'Sân Pleiku'),
('TD03', 2, '2023-10-22', N'Sân Vinh'),
('TD04', 2, '2023-10-23', N'Sân Gò Đậu'),
('TD05', 3, '2023-10-28', N'Sân Hòa Xuân'),
('TD06', 3, '2023-10-29', N'Sân Thanh Hóa'),
('TD07', 4, '2023-11-04', N'Sân Thống Nhất'),
('TD08', 4, '2023-11-05', N'Sân Lạch Tray'),
('TD09', 5, '2023-11-10', N'Sân Quy Nhơn'),
('TD10', 5, '2023-11-11', N'Sân Thiên Trường'),
('TD11', 6, '2023-11-18', N'Sân Tam Kỳ'),
('TD12', 6, '2023-11-19', N'Sân Long An'),
('TD13', 7, '2023-11-24', N'Sân Cao Lãnh'),
('TD14', 7, '2023-11-25', N'Sân Cần Thơ'),
('TD15', 8, '2023-12-01', N'Sân Phú Yên'),
('TD16', 8, '2023-12-02', N'Sân Hàng Đẫy'),
('TD17', 9, '2023-12-08', N'Sân Pleiku'),
('TD18', 9, '2023-12-09', N'Sân Vinh'),
('TD19', 10, '2023-12-15', N'Sân Gò Đậu'),
('TD20', 10, '2023-12-16', N'Sân Hòa Xuân');

INSERT INTO BANTHANG (MaBT, MaTD, MaCT, PhutGhi, LoaiBT) VALUES 
('BT01', 'TD01', 'CT01', 25, N'Thường'),
('BT02', 'TD01', 'CT06', 60, N'Phạt đền'),
('BT03', 'TD02', 'CT02', 45, N'Thường'),
('BT04', 'TD02', 'CT09', 88, N'Đánh đầu'),
('BT05', 'TD03', 'CT03', 12, N'Thường'),
('BT06', 'TD03', 'CT19', 90, N'Phạt đền'),
('BT07', 'TD04', 'CT04', 35, N'Thường'),
('BT08', 'TD05', 'CT05', 50, N'Đánh đầu'),
('BT09', 'TD06', 'CT02', 70, N'Thường'),
('BT10', 'TD07', 'CT01', 15, N'Thường'),
('BT11', 'TD08', 'CT10', 40, N'Phạt đền'),
('BT12', 'TD09', 'CT11', 55, N'Thường'),
('BT13', 'TD10', 'CT14', 77, N'Đánh đầu'),
('BT14', 'TD11', 'CT15', 20, N'Thường'),
('BT15', 'TD12', 'CT17', 65, N'Thường'),
('BT16', 'TD13', 'CT18', 89, N'Phạt đền'),
('BT17', 'TD14', 'CT20', 33, N'Thường'),
('BT18', 'TD15', 'CT08', 44, N'Đánh đầu'),
('BT19', 'TD16', 'CT12', 82, N'Thường'),
('BT20', 'TD17', 'CT13', 90, N'Đánh đầu');
GO

delete BANTHANG
delete TRANDAU
delete CAUTHU
delete DOIBONG

select * from DOIBONG
select * from CAUTHU
select * from TRANDAU
select * from BANTHANG

--Câu 3
--a liệt kê danh sách cầu thủ chơi vị trí 'Tiền Đạo'
select *
from CAUTHU c
where c.ViTri = N'Tiền Đạo'

--b Lập danh sách bàn thắng được ghi ở vòng đấu thứ 2 bởi họ "Nguyễn" sau phút thứ 60
select c.HoTen, d.TenDoi, b.PhutGhi, t.NgayDau, t.VongDau
from BANTHANG b, CAUTHU c, DOIBONG d, TRANDAU t
where b.MaCT = c.MaCT and c.MaDoi = d.MaDoi and t.MaTD = b.MaTD and
		c.HoTen like N'Nguyễn%' and b.PhutGhi > 60 and t.VongDau = 2
--c. Thống kê danh sách cầu thủ đã ghi từ 2 bàn thắng trở lên, 
--thông tin hiển thị gồm: mã cầu thủ, họ tên, tên đội, số bàn thắng.

select c.MaCT, c.HoTen, d.TenDoi, COUNT(b.MaBT) as SoBanThang
from CAUTHU c, DOIBONG d, BANTHANG b
where c.MaCT = b.MaCT and d.MaDoi = c.MaDoi
group by c.MaCT, c.HoTen, d.TenDoi
having COUNT(*) >= 2

--Câu 4 (CLO2) 2.0 điểm:
--Tạo View hiển thị các thông tin sau: mã bàn thắng, vòng đấu, ngày đấu, 
--sân đấu, họ tên cầu thủ, số áo, tên đội, phút ghi, loại bàn thắng của 
--những bàn thắng được ghi trong tháng 10 năm 2023.
create view VIEW_NHUNG_BAN_THANG
as
	select b.MaBT, t.VongDau, t.NgayDau, t.SanDau, 
		c.HoTen, c.SoAo, d.TenDoi, b.PhutGhi,b.LoaiBT
	from BANTHANG b, TRANDAU t, DOIBONG d, CAUTHU c
	where b.MaTD = t.MaTD and c.MaCT = b.MaCT and d.MaDoi = c.MaDoi and
	MONTH(t.NgayDau) = 10 and YEAR(t.NgayDau) = 2023

select * from VIEW_NHUNG_BAN_THANG

--Câu 5 (CLO3) 2.0 điểm:
--Sau vòng 2, ban tổ chức giải yêu cầu các thay đổi:

--Giải cho phép đăng ký cầu thủ nước ngoài nên cần lưu thêm quốc tịch 
--của cầu thủ; cập nhật quốc tịch “Brazil” cho cầu thủ “CT04”.
alter table CAUTHU
add QuocTich nvarchar(100)

update CAUTHU
set QuocTich = N'Brazil'
where MaCT = 'CT04'

--Qua xem lại video, bàn thắng “BT02” được xác định do cầu thủ “CT05” 
--ghi chứ không phải “CT06”, cần sửa lại dữ liệu.
update BANTHANG
set MaCT = 'CT05'
where MaBT = 'BT02'
select * from BANTHANG


--Trận đấu “TD02” bị hủy kết quả do đội bóng vi phạm điều lệ,
--cần xóa trận đấu này và các bàn thắng của trận khỏi hệ thống
DELETE BANTHANG
where MaTD = 'TD02'

DELETE TRANDAU
where MaTD = 'TD02'
select * from TRANDAU
