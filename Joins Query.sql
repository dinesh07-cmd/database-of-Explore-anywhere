                             
                             Joinsss 
 
     

     select top 1 * from Cities
     
     select top 1 *from Category
     select top 1 *from Vendors 
     select top 1 *from HOTEL_LOCATION
     select top 1 *from groceryshop_LOCATION
     select top 1 *from Temple_Location
     select top 1 *from Hospital_Location
     select top 1 *from Construction_mt_Location
     select top 1 *from Entertainment_places
     select top 1 *from Productss
     select top 1 *from Orderss
     select top 1 *from Paymentss 
     select top 1 *from  Reviews 
---  1.Show all users with their city names.

 select C.City_name,U.User_ID from Cities C
 inner join Users U on C.City_ID=U.City_ID

--- 2.List vendors with their category name and city.

Select V.Vendor_ID,V.Ventorname,Y.Category_name ,C.City_name From Vendors V
INNER JOIN Category Y on V.City_ID=Y.City_ID
INNER JOIN Cities C on C.City_ID= Y.City_ID