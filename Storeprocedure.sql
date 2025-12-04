use EXPLOREANYWHERE

create procedure prg_project as

BEGIN
select COUNT(*) Country,
City_name,State from Cities

group by City_name,State
ORDER BY City_name
end



Alter procedure prg_project as 

Begin
select Count(*) Country,
City_name,State from Cities
group by City_name,State
end

Exec prg_project 


create procedure  prg_project1 as
BEGIN
select * from prg_project;
--------------------------------------------------------------------------------------------------------------
                                         Storeprocedures Questions


1) Basic Stored Procedure Questions

1.Get all users in a specific city

Write a stored procedure that accepts a City_ID and returns all users living in that city.

2.Get vendors by category

Create a procedure that accepts a Category_ID and returns all vendors under that category.

3.Fetch hotel details for a city

A stored procedure to return all hotels in a given City_ID with their price range.

4.Retrieve orders of a user

Write a procedure that accepts a User_ID and returns all orders placed by that user.

5.Get payments for an order

Procedure that accepts OrderID and returns payment details for that order.

2)  Intermediate Stored Procedure Questions

1.Top-rated vendors in a city

Procedure that accepts City_ID and returns vendors with ratings above 4.5.

2.Category-wise vendor count

Create a procedure that returns the number of vendors available in each category.

3.List products of a vendor

A procedure that takes Vendor_ID and returns all products with their stock quantity.

4.Find temples in a city

Write a procedure that accepts City_ID and lists all temples.

5.Orders by status

Procedure to fetch orders by a given status (Pending, Completed, etc.).

3) Advanced Stored Procedure Questions

1.Monthly sales report for vendors

A procedure that accepts Vendor_ID and Month and returns total sales in that month.

2.Average rating of a vendor

Procedure that calculates and returns the average rating from the Reviews table for a given vendor.

3.Find best-selling product

Write a stored procedure that identifies the product with the highest number of orders.

4.Multi-table join query

A procedure that accepts User_ID and returns order details with product names, vendor names, and payment status.

5.City insights dashboard

Procedure that accepts City_ID and returns:

Total users in the city

Total vendors

Total orders placed

Total revenue generated

select*from Cities
Select * from Vendors

---------------------------------------------------------------------------------------
 
1.Get all users in a specific city

--- Write a stored procedure that accepts a City_ID and returns all users living in that city.


 Alter procedure prg_project1 @City_ID int
 as
 BEGIN
 Select City_name,City_ID from Cities
 where City_ID=@City_ID
 End

    Exec prg_project1 @City_ID='1'




2.Get vendors by category

---Create a procedure that accepts a Category_ID and returns all vendors under that category.


alter Procedure prg_project2 @Category_ID int
as
BEGIN

Select  c.City_name,v.Category_ID,v.Ventorname from Cities c
join Vendors v on c.City_ID=v.City_ID
where c.Category_ID=@Category_ID


end

Exec prg_project2 @Country='India'

3.Find best-selling product

----Write a stored procedure that identifies the product with the highest number of orders.

CREATE TABLE Productss
    (
    Products_ID int primary key identity(1,1),
    Vendor_ID int,
    Product_name varchar(500),
    Price decimal(10,2),
    StockQTY int Default 0,
    Foreign key(Vendor_ID) REFERENCES Vendors(Vendor_ID)
    );

CREATE TABLE Orderss
   (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    VendorID INT,
    OrderDate DATETIME DEFAULT /GETDATE(),
    TotalAmount DECIMAL(12,2),
    Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES Users(User_ID),
    FOREIGN KEY (VendorID) REFERENCES Vendors(Vendor_ID)
    );

create procedure prg_project3 @
as 
begin

select sum(p.Products_ID) as product_name,sum(o.OrderID) ,p.Product_name AS totalorders from Productss p
inner join Orderss o on p.Vendor_ID=o.VendorID
group by p.Product_name
having count (p.Product_name)>sum(o.OrderID)
end
exec prg_project3


create procedure prg_project4 @Product_ID int,@Product_name varchar(500)
as
begin

select count(o.OrderID),p.Product_name from Orderss o
join Productss p on p.Vendor_ID=o.VendorID
where Products_ID=@Products_ID and Product_name=@Product_name
group by p.Product_name 
end







CREATE TABLE Productss
    (
    Products_ID int primary key identity(1,1),
    Vendor_ID int,
    Product_name varchar(500),
    Price decimal(10,2),
    StockQTY int Default 0,
    Foreign key(Vendor_ID) REFERENCES Vendors(Vendor_ID)
    );

CREATE TABLE Orderss
   (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT,
    VendorID INT,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(12,2),
    Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (UserID) REFERENCES Users(User_ID),
    FOREIGN KEY (VendorID) REFERENCES Vendors(Vendor_ID)
    );
   
CREATE TABLE Paymentss 
    (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT,
    PaymentDate DATETIME DEFAULT GETDATE(),
    Amount DECIMAL(12,2),
    Method VARCHAR(50),
    Status VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orderss(OrderID)
    );


questions:Create a stored procedure to generate a sales report
(total orders, total payments, and total products sold) for a given date range


create procedure producre_call1
as
begin
select count(o.OrderID) as total_Orders,sum(p1.PaymentID),sum(p.Products_ID) from Productss p
join Orderss o on p.Vendor_ID=o.VendorID
join Paymentss p1 on p1.OrderID=o.OrderID
end
 
 exec producre_call1



 alter procedure producre_call1
 as
 begin






 end