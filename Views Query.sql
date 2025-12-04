Create view vw_Details as
Select 
    -- City Info
    c.City_ID,
    c.City_name,
    c.State,
    c.Country,

    -- User Info
    u.User_ID,
    u.Full_name,
    u.Email,
    u.Phone_number,

    -- Category Info
    cat.Category_ID,
    cat.Category_name,

    -- Vendor Info
    v.Vendor_ID,
    v.Ventorname,
    v.Address as Vendor_Address,
    v.Contact as Vendor_Contact,
    v.Rating as Vendor_Rating,

    -- Product Info
    p.Products_ID,
    p.Product_name,
    p.Price as Product_Price,
    p.StockQTY,

    -- Order Info
    o.OrderID,
    o.OrderDate,
    o.TotalAmount,
    o.Status as Order_Status,

    -- Payment Info
    pay.PaymentID,
    pay.PaymentDate,
    pay.Amount as Payment_Amount,
    pay.Method as Payment_Method,
    pay.Status as Payment_Status,

    -- Review Info
    r.ReviewID,
    r.Rating as Review_Rating,
    r.Comment as Review_Comment,
    r.ReviewDate,

    -- Hotel Location
    hl.Location_ID as Hotel_Location_ID,
    hl.Location_name as Hotel_Location_Name,
    hl.Hotel_name,
    hl.Room_price as Hotel_Room_Price,

    -- Grocery Shop Location
    gl.Shop_Location_ID,
    gl.Location_name as Grocery_Location_Name,
    gl.Shop_name,
    gl.Room_price as Grocery_Room_Price,

    -- Temple  
    tl.Temple_Location_ID,
    tl.Location_name as Temple_Location_Name,
    tl.Temple_name,

    -- Hospital
    hos.Hospital_Location_ID,
    hos.Location_name as Hospital_Location_Name,
    hos.Hospital_name,

    -- Construction
    cl.Shop_Location_ID as Construction_Location_ID,
    cl.Location_name as Construction_Location_Name,
    cl.Hospital_name as Construction_Hospital_Name,

    -- Entertainment
    ep.Place_Location_ID,
    ep.Location_name as Entertainment_Location_Name,
    ep.Place_name

From Cities c

-- Users
Left join Users u on c.City_ID = u.City_ID

-- Categories
Left join Category cat on c.City_ID = cat.City_ID

-- Vendors
Left join Vendors v on v.City_ID = c.City_ID and v.Category_ID = cat.Category_ID

-- Products
Left join Productss p on p.Vendor_ID = v.Vendor_ID

-- Orders
Left join Orderss o on o.UserID = u.User_ID and o.VendorID = v.Vendor_ID

-- Payments
Left join Paymentss pay on pay.OrderID = o.OrderID

-- Reviews
Left join Reviews r on r.VendorID = v.Vendor_ID and r.UserID = u.User_ID

-- Hotel Location
Left join HOTEL_LOCATION hl on hl.City_ID = c.City_ID

-- Grocery Shop Location
Left join groceryshop_LOCATION gl on gl.Location_ID = hl.Location_ID

-- Temple Location
Left join Temple_Location tl on tl.Location_ID = gl.City_ID

-- Hospital Location
Left join Hospital_Location hos on hos.Location_ID = tl.City_ID

-- Construction Location
Left join Construction_mt_Location cl on cl.Location_ID = hos.City_ID

-- Entertainment Places
Left join Entertainment_places ep on ep.Location_ID = cl.City_ID;

select *from vw_Details


drop view vw_Details


Select * from Cities;
SELECT*FROM Users;
Select*from Category;
select*from Vendors;
Select*from Productss;
Select*from Orderss;
Select*from Paymentss;
Select*from Reviews;
Select *from HOTEL_LOCATION;
Select *from groceryshop_LOCATION;
select*from Temple_Location
select*from Hospital_Location
select*from Construction_mt_Location
Select*from Entertainment_places;
 
  
Select top 1*from Productss;
Select top 1*from Orderss;
Select top 1*from Paymentss;
Select top 1*from Reviews;


create view vw_project as
Select 
    -- City Info
    c.City_ID,
    c.City_name,
    c.State,
    c.Country,

    -- User Info
    u.User_ID,
    u.Full_name,
    u.Email,
    u.Phone_number,
    
     -- Category Info
    cat.Category_ID,
    cat.Category_name,

    -- Vendor Info
    v.Vendor_ID,
    v.Ventorname,
    v.Address as Vendor_Address,
    v.Contact as Vendor_Contact,
    v.Rating as Vendor_Rating,

    -- Product Info
    p.Products_ID,
    p.Product_name,
    p.Price as Product_Price,
    p.StockQTY,

     -- Order Info
    o.OrderID,
    o.OrderDate,
    o.TotalAmount,
    o.Status as Order_Status,

    -- Payment Info
    pay.PaymentID,
    pay.PaymentDate,
    pay.Amount as Payment_Amount,
    pay.Method as Payment_Method,
    pay.Status as Payment_Status,

    -- Review Info
    r.ReviewID,
    r.Rating as Review_Rating,
    r.Comment as Review_Comment,
    r.ReviewDate,

    -- Hotel Location

    hl.Location_ID as Hotel_Location_ID,
    hl.Location_name as Hotel_Location_Name,
    hl.Hotel_name,
    hl.Room_price as Hotel_Room_Price,

    -- Grocery Shop Location
    gl.Shop_Location_ID,
    gl.Location_name as Grocery_Location_Name,
    gl.Shop_name,
    gl.Room_price as Grocery_Room_Price,
    

     -- Temple  
    tl.Temple_Location_ID,
    tl.Location_name as Temple_Location_Name,
    tl.Temple_name,

     -- Hospital
    hos.Hospital_Location_ID,
    hos.Location_name as Hospital_Location_Name,
    hos.Hospital_name




    from Cities c

    -- Users
    inner join Users u on c.City_ID=u.City_ID

    -- Category
    left join Category cat on u.City_ID=cat.City_ID

    --Vendors
   
     left join Vendors v on cat.City_ID=v.City_ID AND cat.Category_ID=v.Category_ID

    --Products
     left join Productss p on v.Vendor_ID=p.Vendor_ID

     --Order  
     inner join Orderss o on u.User_ID =o.UserID and v.Vendor_ID=o.VendorID

     --Payment

     inner join Paymentss pay on o.OrderID=pay.OrderID

     --Reviews

     inner join Reviews r on u.User_ID=r.UserID and v.Vendor_ID=r.VendorID

     -- Hotel Location

     inner join HOTEL_LOCATION hl on hl.City_ID=c.City_ID

     -- Grocery Shop Location

     inner join groceryshop_LOCATION gl on hl.City_ID=gl.City_ID and hl.Location_ID =gl.Location_ID

     --Temple_Location;

     inner join Temple_Location tl on gl.City_ID =tl.City_ID and tl.Location_name=gl.Location_name

     -- Hospital Location

     inner join 







