use NORTHWND

--Vd1: Hãy cho biết mỗi khách hàng có bao nhiêu đơn hàng
select CustomerID, COUNT(OrderID) as DonHang
from Orders
group by CustomerID 

--Vd2 Hãy tính giá trị đơn giá trung bình theo mõi nhà cung cấp sản phẩm
select SupplierID,AVG(ProductID) as AvgUnitPrice
from Products
group by SupplierID

--Vd3: Hãy cho biết mỗi thể loại có tổng số bao nhiêu sản phẩm trong kho 
select CategoryID, SUM(UnitsInStock) as TongSanPham
from Products
group by CategoryID

--VD4 Hãy cho biết giá vận chuyên thấp nhất và lớn nhất của các đơn hàng theo 
--từng thành phố và quốc gia khác nhau
select ShipCity, ShipCountry, MAX(Freight) as MaxFreight, 
MIN(Freight) as MinFreight
from Orders
group by ShipCity, ShipCountry

--BT1 Hãy thống kê số lượng nhân theo từng quốc gia khác nhau
select e.Country, COUNT(e.EmployeeID) as SLNhanVien
from Employees e
group by e.Country

--Challenges1: Write an SQL statement 
--Thống kê số khách hàng ở từng quốc gia, từng thành phố
--Tìm các khách hàng có CompanyName có chữ a trong tên
--Sắp xếp theo chiều A-Z Country
select c.Country, c.City, COUNT(c.CustomerID) as SoKhachHang
from Customers c
where c.CompanyName like '%a%'
group by c.Country, c.City
order by Country 

--Challenges2: Write an SQL Statment
-- Tính tổng số tiền vận chuyển ở từng thành phố, quốc qua
-- Chỉ lấy những ShipName có có chữ 'b' 
--Sắp xếp theo chiều từ A-Z của ShipNAme

select o.ShipCity, o.ShipCountry, SUM(o.Freight) as Tong				
from Orders o
where o.ShipName like '%b%'
group by o.ShipCity, o.ShipCountry
order by o.ShipCountry desc