create database youtube;
use youtube;
##task 3 spcific city
select*from youtube.customers;
select * from youtube.customers
WHERE city = 'North Derrickside';
select Name,City from youtube.customers;
## task 3 products under fruite category
select * from products
where category = 'Fruits'; 
## task 4
create table Customer (CustomerID int primary key,Name varchar(100) unique,Age int not null check (Age > 18));
insert into Customer
values (104, 'Vijay', 23);
insert into Customer
values (105, 'Ravi', 20);
select *from Customer
## task 5 insert
select * from products;
describe Products;
insert into Products
(ProductID, ProductName, Category, SubCategory,
 PricePerUnit, StockQuantity, SupplierID)
values
('219874eyajues393', 'Apple', 'Fruits', 'Fresh Fruits', 150, 50, '14768i6t765675'),
('10435te74e5ye552', 'Banana', 'Fruits', 'Fresh Fruits', 60, 100, '2645r656r56667'),
('10376t7utuytuyht', 'Orange', 'Fruits', 'Fresh Fruits', 80, 75, '367r7tyuty67tu6');
select * from products;
## task 6 update
select * from products;
update Products
set StockQuantity = 296
where ProductID = '057658892-c750-44cc-96e2-31fa53d42cb2';
## task 7 delete suppliers
select* from suppliers;
set SQL_SAFE_UPDATES = 0;
delete from suppliers
where City = 'New James';
## task 8 check reviews table
alter table Reviews
add constraint chk_rating
check(Rating between 1 and 5);
select*from reviews;
## task  clauses
## where
select *from Orders
where OrderDate > '2024-01-01';
## having
select ProductID, avg(Rating) as Average_Rating from Reviews
group by ProductID
having avg(Rating) > 4;
## group by,order by
select * from order_details;
select p.ProductID,p.ProductName,sum(od.Quantity * od.UnitPrice) as TotalSales from Products p
join order_details od
on p.ProductID = od.ProductID
group by p.ProductID, p.ProductName
order by TotalSales desc;
## task 10
select c.CustomerID,c.Name,sum(od.Quantity * od.UnitPrice) as TotalSpending from Customers c
join Orders o
on c.CustomerID = o.CustomerID
join Order_details od
on o.OrderID = od.OrderID
group by c.CustomerID,c.Name;
## task 11
select s.SupplierID,s.SupplierName,sum(p.StockQuantity) as TotalStock from Suppliers s
join Products p
on s.SupplierID = p.SupplierID
group by s.SupplierID, s.SupplierName
order by TotalStock desc
limit 2;
 