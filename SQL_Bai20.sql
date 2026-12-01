--VD1: Hãy cho biết những khách hàng nào đã đặt nhiều hơn 20 đơn, sắp xếp theo thứ tự tổng số đơn hàng 
--giảm dần
select CustomerID, COUNT(OrderID) as SoDonHang
from Orders
group by CustomerID
having COUNT(*) > 20
order by SoDonHang desc

--VD2 Hãy lọc ra những nhà cung cấp sản phẩm có tổng số lượng
--hàng trong kho lớn hơn 30, và có trung bình đơn giá có giá trị dưới 50
select SupplierID, SUM(UnitsInStock) as TongSoLuongTrongKho, 
		AVG(UnitPrice) as TrungBinhDonGia
from Products 
group by SupplierID
having SUM(UnitsInStock) > 30 and AVG(UnitPrice) < 50

--VD3: Hãy cho biết tổng số tiền vận chuyển của từng tháng
--trong nửa năm sau của năm 1996, sắp xếp tháng tăng dần
--Tổng tiền
select MONTH(ShippedDate) as Month, SUM(Freight) as TongSoTien
from Orders
where (ShippedDate) BETWEEN '1996-07-01' and '1996-12-31'
group by MONTH(ShippedDate)
order by Month 

--VD3: Hãy cho biết tổng số tiền vận chuyển của từng tháng
--trong nửa năm sau của năm 1996, sắp xếp tháng tăng dần
--Tổng tiền vận chuyển lớn hơn 1000 đô
select MONTH(ShippedDate) as Month, SUM(Freight) as TongSoTien
from Orders
where (ShippedDate) BETWEEN '1996-07-01' and '1996-12-31'
group by MONTH(ShippedDate)
having SUM(Freight) > 1000
order by Month 

--BT1 Hãy lọc ra những thành phố có số lượng đơn hàng > 16
--và sắp xếp theo tổng số lượng giảm dần
select ShipCity, COUNT(OrderID) as SoLuongDon
from Orders
group by ShipCity
having COUNT(OrderID) > 16
order by SoLuongDon desc

--Thử thách 1: lọc ra thành phố có 
--trung bình phí vận chuyển (freight) > 100 và sắp xếp theo thứ tự giảm dần của  trung bình
--phí vận chuyển từ bảng orders
select ShipCity, AVG(Freight) as TrungBinhPhiVanChuyen
from Orders
group by ShipCity
having AVG(Freight) > 100
order by TrungBinhPhiVanChuyen desc

--Thử thách 2: lọc ra mã các nhà cung cấp có số lượng 
--đơn hàng đã được đặt UnitsOnOrder > 100 từ bảng Products
select SupplierID, SUM(UnitsOnOrder) as SoLuongDon
from Products
group by SupplierID
having SUM(UnitsOnOrder) > 100

