--BT1 Hãy cho biết những khách hàng nào đã đặt nhiều hơn 20 đơn
--hàng, sắp xếp theo thứ tự tổng số đơn hầng giảm dần
select CustomerID, COUNT(OrderID) as SoDon
from Orders
group by CustomerID
having COUNT(OrderID) > 20
order by SoDon desc

--BT2 Hãy lọc ra các nhân viên có tổng số đơn hàng lớn hơn 
--hoặc bằng 100, sắp xếp theo tổng số đơn hàng giảm dầ
select EmployeeID, COUNT(OrderID) as SoDon
from Orders
group by EmployeeID
having COUNT(*) >= 100
order by SoDon desc

--BT3 Hãy cho biết những thể loại có số sản phẩm khác nhau lớn hơn 11
select CategoryID, COUNT(ProductID) as SoSanPham
from Products
group by CategoryID
having COUNT(ProductID) > 11

--BT4 Hãy cho biết những thể loại có số tổng số lượng sản phẩm trong kho lớn hơn 350
select CategoryID, SUM(UnitsInStock) as SoLuongSP
from Products
group by CategoryID
having SUM(UnitsInStock) > 350

--BT5 Hãy cho biết những quốc gia nào có nhiều hơn 7 đơn hàng
select ShipCountry, COUNT(OrderID) as SoLuongDonHang
from Orders 
group by ShipCountry
having COUNT(OrderID) > 7

--BT6 Hãy cho biết những ngày nào có nhiều hơn 5 đơn hàng được giao,
--sắp xếp tăng dần theo ngày giao hàng
select ShippedDate, COUNT(OrderID) as SoLuongDon
from Orders
group by ShippedDate
having COUNT(OrderID) > 5
order by ShippedDate

--BT7 Hãy cho biết những quốc gia bắt đầu bằng chữ 'A' hoặc 'G'
--và có số lượng đơn hàng lớn hơn 29
select ShipCountry, COUNT(OrderID) as SoLuongDon
from Orders
where ShipCountry Like 'A%' or ShipCountry Like 'G%'
group by ShipCountry
having COUNT(*) > 29

--BT8 Hãy cho biết nhưng thành phố nào có đơn số lượng đơn hàng được giao
--là khác 1 và 2, ngày được giao hàng từ 01/03/1997 - 31/08/1997
select ShipCity, COUNT(*) as SoLuongDon
from Orders
where OrderDate between '1997-04-01' and '1997-08-31'
group by ShipCity
having COUNT(*) <> 1 and  COUNT(*) <> 2