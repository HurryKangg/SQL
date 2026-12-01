use NORTHWND

--VD1: Tính số lượng đơn đặt hàng trong năm 1997 của từng khách hàng
select o.CustomerID, 
	COUNT(o.OrderID) as SoLuongDon,
	YEAR(o.OrderDate) as Year
from Orders o
where YEAR(o.OrderDate) = 1997
group by o.CustomerID, YEAR(o.OrderDate)

--VD2: Hãy lọc ra các đơn hàng được đặt hàng vào tháng 5 1997
select * 
from Orders o
where MONTH(o.OrderDate) = 5 and Year(o.OrderDate) = 1997

--VD3: Hãy lọc ra các đơn hàng đặt vào ngày 4 tháng 9 năm 1996
select *
from Orders o
where DAY(o.OrderDate) = 4 and MONTH(o.OrderDate) = 9 and Year(o.OrderDate) = 1996

select *
from Orders o
where o.OrderDate = '1996-9-4'

--VD4: lấy danh sách khách hàng đặt hàng trong năm 1998 và số đơn hàng mõi tháng, sắp xếp tháng tăng dần
select o.CustomerID, COUNT(o.OrderID) as SoDonHang,
MONTH(o.OrderDate) as Month,
YEAR(o.OrderDate) as Year
from Orders o
where YEAR(o.OrderDate) = 1998
group by o.CustomerID,MONTH(o.OrderDate),YEAR(o.OrderDate)
order by Month 

--BT1: Hãy lọc các đơn hàng đã được giao vào tháng 5, và sắp tăng dần theo năm
select * 
from Orders 
where MONTH(OrderDate) = 5
order by YEAR(OrderDate)

-- Bài tập:
-- Đếm tổng số đơn hàng và tổng số tiền vận chuyển (freight)
-- theo từng quốc gia trong bảng Orders, với đk:
-- giao trễ (ShippedDate > RequiredDate)
-- có ngày đặt hàng trong năm 1996 đến năm 1997
-- sắp xếp lại A -> Z của tên nước
select ShipCountry, 
	COUNT(OrderID) as SoDongHang, 
	SUM(Freight) as TongVanChuyen
from Orders
where (ShippedDate > RequiredDate) and
		(YEAR(OrderDate) between 1996 and 1997)
group by ShipCountry
order by ShipCountry

-- Thử thách 2: Liệt kê các thành phố (ShipCity) có từ 5 đơn hàng 
-- trở lên được giao trong tháng 12 của bất kỳ năm nào.
-- Sắp xếp theo số lượng đơn hàng giảm dần
select ShipCity, COUNT(OrderID) as SLHD
from Orders 
where MONTH(ShippedDate) = 12
group by ShipCity
having COUNT(OrderID) > 5
order by SLHD desc

