-- 1. Cities
INSERT INTO Cities (City_name, State, Country) VALUES
('Mumbai', 'Maharashtra', 'India'),
('Delhi', 'Delhi', 'India'),
('Kolkata', 'West Bengal', 'India'),
('Pune', 'Maharashtra', 'India'),
('Jaipur', 'Rajasthan', 'India'),
('Ahmedabad', 'Gujarat','India'),
('Lucknow', 'Uttar Pradesh','India'),
('Chandigarh', 'Chandigarh','India'),
('Hyderabad', 'Telangana','India'),
('Bengaluru', 'Karnataka','India'),
('Chennai', 'Tamil Nadu','India'),
('Nagpur', 'Maharashtra','India'),
('Bhopal', 'Madhya Pradesh','India'),
('Patna', 'Bihar','India'),
('Surat', 'Gujarat','India'),
('Coimbatore', 'Tamil Nadu','India'),
('Mysuru', 'Karnataka','India'),
('Varanasi', 'Uttar Pradesh','India'),
('Amritsar', 'Punjab','India'),
('Visakhapatnam', 'Andhra Pradesh','India'),
('Indore', 'Madhya Pradesh','India');

Select * from Cities;

-- 2. Users
INSERT INTO Users (Full_name, Email, Phone_number, City_ID) VALUES
('Sneha Kapoor', 'sneha@example.com', '9876543213', 4),
('Anil Mehta', 'anil@example.com', '9876543214', 5),
('Rohit Verma', 'rohit@example.com', '9876543215', 6),
('Divya Singh', 'divya@example.com', '9876543216', 7),
('Manoj Nair', 'manoj@example.com', '9876543217', 8),
('Priya Sharma', 'priya@example.com', '9876543218', 1),
('Karan Malhotra', 'karan@example.com', '9876543219', 2),
('Neha Reddy', 'neha@example.com', '9876543220', 3),
('Arjun Iyer', 'arjun@example.com', '9876543221', 9),
('Meera Joshi', 'meera@example.com', '9876543222', 10),
('Siddharth Rao', 'siddharth@example.com', '9876543223', 11),
('Pooja Deshmukh', 'pooja@example.com', '9876543224', 12),
('Rahul Choudhary', 'rahul@example.com', '9876543225', 13),
('Vikram Sethi', 'vikram@example.com', '9876543226', 14),
('Ananya Gupta', 'ananya@example.com', '9876543227', 15),
('Ramesh Pillai', 'ramesh@example.com', '9876543228', 16),
('Shreya Menon', 'shreya@example.com', '9876543229', 17),
('Amitabh Das', 'amitabh@example.com', '9876543230', 18),
('Kavita Bansal', 'kavita@example.com', '9876543231', 19),
('Harish Kumar', 'harish@example.com', '9876543232', 20),
('Swati Chauhan', 'swati@example.com', '9876543233', 21);

SELECT*FROM Users;


-- 3. Category
INSERT INTO Category (Category_name, City_ID) VALUES
('Spa & Wellness', 1),
('Sports', 2),
('Education', 3),
('Transport', 4),
('Real Estate', 5),
('Healthcare', 6),
('Entertainment', 7),
('Restaurants', 8),
('Hotels', 9),
('Shopping', 10),
('Technology', 11),
('Finance', 12),
('Tourism', 13),
('Cultural Events', 14),
('Construction', 15),
('Automobile Services', 16),
('Grocery Stores', 17),
('Textiles', 18),
('Electronics', 19),
('Furniture', 20),
('Jewellery', 21);

Select*from Category;

-- 4. Vendors
INSERT INTO Vendors (Vendor_ID, Ventorname, Category_ID, City_ID, Address, Contact, Rating) VALUES
(1, 'Oberoi Spa', 1, 1, 'Marine Drive, Mumbai', '9811111111', 4.7),
(2, 'Delhi Sports Arena', 2, 2, 'Nehru Place, Delhi', '9822222222', 4.3),
(3, 'Kolkata Study Circle', 3, 3, 'Salt Lake, Kolkata', '9833333333', 4.5),
(4, 'Pune Transport Services', 4, 4, 'Koregaon Park, Pune', '9844444444', 4.1),
(5, 'Jaipur Realty Hub', 5, 5, 'MI Road, Jaipur', '9855555555', 4.4),
(6, 'Ahmedabad Health Clinic', 6, 6, 'CG Road, Ahmedabad', '9866666666', 4.6),
(7, 'Lucknow Cineplex', 7, 7, 'Hazratganj, LBengaluruucknow', '9877777777', 4.2),
(8, 'Chandigarh Food Court', 8, 8, 'Sector 17, Chandigarh', '9888888888', 4.5),
(9, 'Hyderabad Grand Hotel', 9, 9, 'Banjara Hills, Hyderabad', '9899999999', 4.8),
(10, 'Bangalore Central Mall', 10, 10, 'MG Road, ', '9900000000', 4.3),
(11, 'Chennai Tech Park', 11, 11, 'OMR Road, Chennai', '9911111111', 4.6),
(12, 'Nagpur Finance Corp', 12, 12, 'Sitabuldi, Nagpur', '9922222222', 4.0),
(13, 'Bhopal Tourism Agency', 13, 13, 'MP Nagar, Bhopal', '9933333333', 4.2),
(14, 'Patna Cultural Events', 14, 14, 'Fraser Road, Patna', '9944444444', 4.1),
(15, 'Surat Marble Traders', 15, 15, 'Ring Road, Surat', '9955555555', 4.4),
(16, 'Coimbatore Automobiles', 16, 16, 'Peelamedu, Coimbatore', '9966666666', 4.3),
(17, 'Mysuru SuperMart', 17, 17, 'Devaraj Urs Road, Mysuru', '9977777777', 4.5),
(18, 'Varanasi Saree House', 18, 18, 'Godowlia, Varanasi', '9988888888', 4.7),
(19, 'Amritsar Electronics', 19, 19, 'Hall Bazaar, Amritsar', '9999999999', 4.4),
(20, 'Vizag Furniture World', 20, 20, 'Dwaraka Nagar, Visakhapatnam', '9812345678', 4.2),
(21, 'Indore Jewels', 21, 21, 'Rajwada, Indore', '9823456789', 4.6);

select*from Vendors;

-- 5. HOTEL_LOCATION

INSERT INTO HOTEL_LOCATION (Location_ID, City_ID, Location_name, Hotel_name, Room_price) VALUES
(1, 1, 'Marine Drive', 'Taj Mahal Palace', 15000.00),
(2, 2, 'Connaught Place', 'The Lalit Delhi', 9500.00),
(3, 3, 'Park Street', 'The Oberoi Grand', 11000.00),
(4, 4, 'Koregaon Park', 'The Westin Pune', 8800.00),
(5, 5, 'Amer Road', 'Rambagh Palace', 18000.00),
(6, 6, 'CG Road', 'Hyatt Regency Ahmedabad', 9700.00),
(7, 7, 'Hazratganj', 'Taj Mahal Lucknow', 10200.00),
(8, 8, 'Sector 17', 'JW Marriott Chandigarh', 12500.00),
(9, 9, 'Banjara Hills', 'Taj Krishna Hyderabad', 11500.00),
(10, 10, 'MG Road', 'ITC Gardenia Bengaluru', 14000.00),
(11, 11, 'Guindy', 'Leela Palace Chennai', 16000.00),
(12, 12, 'Sitabuldi', 'Radisson Blu Nagpur', 8900.00),
(13, 13, 'Arera Hills', 'Courtyard by Marriott Bhopal', 9300.00),
(14, 14, 'Fraser Road', 'Lemon Tree Premier Patna', 8700.00),
(15, 15, 'Ring Road', 'Surat Marriott Hotel', 9500.00),
(16, 16, 'Peelamedu', 'Vivanta Coimbatore', 9100.00),
(17, 17, 'Lashkar Mohalla', 'Radisson Blu Mysore', 9800.00),
(18, 18, 'Godowlia', 'Hotel Clarks Varanasi', 8600.00),
(19, 19, 'Hall Bazaar', 'Hyatt Amritsar', 10800.00),
(20, 20, 'Beach Road', 'The Park Visakhapatnam', 9400.00),
(21, 21, 'Rajwada', 'Sayaji Hotel Indore', 9200.00);

Select*from HOTEL_LOCATION;




-- 6. groceryshop_LOCATION
INSERT INTO groceryshop_LOCATION (City_ID, Location_name, Shop_name, Room_price, Location_ID) VALUES
(1, 'Marine Drive', 'Reliance Fresh', 2500.00, 1),
(2, 'Connaught Place', 'Big Bazaar', 2700.00, 2),
(3, 'Park Street', 'More Supermarket', 2300.00, 3),
(4, 'Koregaon Park', 'D-Mart', 2600.00, 4),
(5, 'Amer Road', 'Heritage Fresh', 2800.00, 5),
(6, 'CG Road', 'Vishal Mega Mart', 2400.00, 6),
(7, 'Hazratganj', 'Easyday Club', 2200.00, 7),
(8, 'Sector 17', 'Spencer’s Retail', 2500.00, 8),
(9, 'Banjara Hills', 'Ratnadeep Supermarket', 3000.00, 9),
(10, 'MG Road', 'Nilgiris', 2700.00, 10),
(11, 'Guindy', 'Saravana Stores Grocery', 3200.00, 11),
(12, 'Sitabuldi', 'Star Bazaar', 2600.00, 12),
(13, 'Arera Hills', 'Reliance Smart Point', 2400.00, 13),
(14, 'Fraser Road', '7 Days Supermart', 2100.00, 14),
(15, 'Ring Road', 'Surat Grocery Mart', 2300.00, 15),
(16, 'Peelamedu', 'Kovai Supermarket', 2800.00, 16),
(17, 'Lashkar Mohalla', 'More Daily', 2500.00, 17),
(18, 'Godowlia', 'Varanasi Fresh Mart', 2200.00, 18),
(19, 'Hall Bazaar', 'Punjab Grocery Store', 2600.00, 19),
(20, 'Beach Road', 'Vizag Supermart', 2700.00, 20),
(21, 'Rajwada', 'Indore Grocery World', 2400.00, 21);
Select*from groceryshop_LOCATION;

-- 7. Temple_Location
INSERT INTO Temple_Location (City_ID, Location_name, Temple_name, Location_ID) VALUES
(1, 'Marine Drive', 'Siddhivinayak Temple', 1),
(2, 'Connaught Place', 'Hanuman Mandir', 2),
(3, 'Park Street', 'Kalighat Kali Temple', 3),
(4, 'Koregaon Park', 'Dagadusheth Ganapati Temple', 4),
(5, 'Amer Road', 'Birla Mandir Jaipur', 5),
(6, 'CG Road', 'Swaminarayan Temple Ahmedabad', 6),
(7, 'Hazratganj', 'Mankameshwar Mandir', 7),
(8, 'Sector 17', 'ISKCON Chandigarh', 8),
(9, 'Banjara Hills', 'Birla Mandir Hyderabad', 9),
(10, 'MG Road', 'ISKCON Bengaluru', 10),
(11, 'Guindy', 'Kapaleeshwarar Temple', 11),
(12, 'Sitabuldi', 'Tekdi Ganesh Mandir', 12),
(13, 'Arera Hills', 'Birla Mandir Bhopal', 13),
(14, 'Fraser Road', 'Mahavir Mandir Patna', 14),
(15, 'Ring Road', 'Ambika Niketan Temple Surat', 15),
(16, 'Peelamedu', 'Marudamalai Temple', 16),
(17, 'Lashkar Mohalla', 'Chamundeshwari Temple', 17),
(18, 'Godowlia', 'Kashi Vishwanath Temple', 18),
(19, 'Hall Bazaar', 'Durgiana Temple', 19),
(20, 'Beach Road', 'Simhachalam Temple', 20),
(21, 'Rajwada', 'Khajrana Ganesh Mandir', 21);

Select*from Temple_Location;

-- 8. Hospital_Location

INSERT INTO Hospital_Location (City_ID, Location_name, Hospital_name, Location_ID) VALUES
(1, 'Marine Drive', 'Lilavati Hospital', 1),
(2, 'Karol Bagh', 'Apollo Hospital Delhi', 2),
(3, 'Salt Lake', 'AMRI Hospital Kolkata', 3),
(4, 'Shivaji Nagar', 'Ruby Hall Clinic Pune', 4),
(5, 'Tonk Road', 'Fortis Escorts Hospital Jaipur', 5),
(6, 'Navrangpura', 'Sterling Hospital Ahmedabad', 6),
(7, 'Aliganj', 'Mayo Hospital Lucknow', 7),
(8, 'Sector 32', 'PGI Hospital Chandigarh', 8),
(9, 'Banjara Hills', 'Apollo Hospitals Hyderabad', 9),
(10, 'Whitefield', 'Columbia Asia Hospital Bengaluru', 10),
(11, 'Vadapalani', 'MIOT International Chennai', 11),
(12, 'Dhantoli', 'Care Hospital Nagpur', 12),
(13, 'Arera Colony', 'AIIMS Bhopal', 13),
(14, 'Kankarbagh', 'Paras HMRI Hospital Patna', 14),
(15, 'Athwa', 'Sunshine Global Hospital Surat', 15),
(16, 'RS Puram', 'KG Hospital Coimbatore', 16),
(17, 'Krishna Rajendra Circle', 'Apollo BGS Hospitals Mysuru', 17),
(18, 'Lanka', 'Heritage Hospital Varanasi', 18),
(19, 'Ranjit Avenue', 'Fortis Escorts Hospital Amritsar', 19),
(20, 'Gajuwaka', 'Care Hospitals Visakhapatnam', 20),
(21, 'Indore Bypass', 'Bombay Hospital Indore', 21);

Select*from Hospital_Location;

-- 9. Construction_mt_Location

INSERT INTO Construction_mt_Location (City_ID, Location_name, Hospital_name, Location_ID) VALUES
(1, 'Marine Drive', 'UltraTech Cement Depot', 1),
(2, 'Karol Bagh', 'Shree Ram Hardware Store', 2),
(3, 'Salt Lake', 'Larsen & Toubro Supplier', 3),
(4, 'Shivaji Nagar', 'Tata Steel Mart', 4),
(5, 'Tonk Road', 'Jaipur Builders Mart', 5),
(6, 'Navrangpura', 'Ambuja Cement Store', 6),
(7, 'Aliganj', 'Lucknow Hardware Hub', 7),
(8, 'Sector 32', 'Chandigarh Construction Depot', 8),
(9, 'Banjara Hills', 'Hyderabad Steel Traders', 9),
(10, 'Whitefield', 'Bengaluru Buildmart', 10),
(11, 'Vadapalani', 'Chennai Hardware World', 11),
(12, 'Dhantoli', 'Nagpur Cement Supply', 12),
(13, 'Arera Colony', 'Bhopal Construction Hub', 13),
(14, 'Kankarbagh', 'Patna Hardware & Cement', 14),
(15, 'Athwa', 'Surat Steel & Cement Traders', 15),
(16, 'RS Puram', 'Coimbatore Builders Mart', 16),
(17, 'Krishna Rajendra Circle', 'Mysuru Hardware Depot', 17),
(18, 'Lanka', 'Varanasi Build Supply', 18),
(19, 'Ranjit Avenue', 'Amritsar Construction House', 19),
(20, 'Gajuwaka', 'Vizag Hardware Suppliers', 20),
(21, 'Indore Bypass', 'Indore Cement Traders', 21);

Select*from Construction_mt_Location; 

-- 10. Entertainment_places
INSERT INTO Entertainment_places (City_ID, Location_name, Place_name, Location_ID) VALUES
(1, 'Marine Drive', 'PVR Icon Mumbai', 1),
(2, 'Connaught Place', 'Delhi Haat', 2),
(3, 'Park Street', 'Nicco Park', 3),
(4, 'Shivaji Nagar', 'Phoenix Marketcity Pune', 4),
(5, 'Amer Road', 'Raj Mandir Cinema Jaipur', 5),
(6, 'Navrangpura', 'Ahmedabad One Mall', 6),
(7, 'Hazratganj', 'Wave Mall Lucknow', 7),
(8, 'Sector 17', 'Elante Mall Chandigarh', 8),
(9, 'Banjara Hills', 'Inorbit Mall Hyderabad', 9),
(10, 'Whitefield', 'Wonderla Bengaluru', 10),
(11, 'Vadapalani', 'Escape Cinemas Chennai', 11),
(12, 'Sitabuldi', 'Cinemax Nagpur', 12),
(13, 'Arera Colony', 'DB City Mall Bhopal', 13),
(14, 'Fraser Road', 'P&M Mall Patna', 14),
(15, 'Athwa', 'VR Mall Surat', 15),
(16, 'RS Puram', 'Brookefields Mall Coimbatore', 16),
(17, 'KR Circle', 'Mall of Mysore', 17),
(18, 'Lanka', 'JHV Mall Varanasi', 18),
(19, 'Ranjit Avenue', 'Trilium Mall Amritsar', 19),
(20, 'Dwaraka Nagar', 'CMR Central Vizag', 20),
(21, 'Indore Bypass', 'Treasure Island Mall Indore', 21);

Select*from Entertainment_places;

-- 11. Productss

INSERT INTO Productss (Vendor_ID, Product_name, Price, StockQTY) VALUES
(1, 'Luxury Spa Package', 2500.00, 15),
(2, 'Cricket Bat SS Master', 3200.00, 30),
(3, 'Engineering Mathematics Book', 750.00, 50),
(4, 'Cab Service Ride Voucher', 500.00, 100),
(5, '2 BHK Apartment Deal', 2500000.00, 3),
(6, 'Organic Grocery Basket', 1200.00, 25),
(7, 'Cardiology Health Checkup', 5000.00, 10),
(8, 'Temple Donation Kit', 300.00, 80),
(9, 'Hotel Deluxe Room Stay', 4500.00, 20),
(10, 'Mobile Phone - Samsung Galaxy', 18000.00, 40),
(11, 'Laptop Dell Inspiron', 55000.00, 15),
(12, 'Construction Cement Bag', 380.00, 200),
(13, 'Paint - Asian Paints 20L', 4800.00, 50),
(14, 'School Uniform Set', 900.00, 60),
(15, 'Stationery Combo Pack', 450.00, 100),
(16, 'Movie Tickets - 2', 600.00, 70),
(17, 'Theme Park Entry Pass', 1200.00, 40),
(18, 'Gym Membership - Monthly', 2000.00, 25),
(19, 'Ayurvedic Wellness Kit', 1500.00, 35),
(20, 'Home Furniture Set', 35000.00, 10),
(21, 'LED Smart TV 42 inch', 28000.00, 12);

Select*from Productss;

-- 12. Orderss

INSERT INTO Orderss (UserID, VendorID, OrderDate, TotalAmount, Status) VALUES
(1, 1, '2025-08-01', 2500.00, 'Completed'),
(2, 2, '2025-08-02', 3200.00, 'Pending'),
(3, 3, '2025-08-02', 750.00, 'Shipped'),
(4, 4, '2025-08-03', 500.00, 'Completed'),
(5, 5, '2025-08-04', 2500000.00, 'Pending'),
(6, 6, '2025-08-05', 1200.00, 'Completed'),
(7, 7, '2025-08-06', 5000.00, 'Pending'),
(8, 8, '2025-08-06', 300.00, 'Completed'),
(9, 9, '2025-08-07', 4500.00, 'Cancelled'),
(10, 10, '2025-08-07', 18000.00, 'Shipped'),
(11, 11, '2025-08-08', 55000.00, 'Completed'),
(12, 12, '2025-08-09', 380.00, 'Completed'),
(13, 13, '2025-08-09', 4800.00, 'Pending'),
(14, 14, '2025-08-10', 900.00, 'Completed'),
(15, 15, '2025-08-11', 450.00, 'Completed'),
(16, 16, '2025-08-11', 600.00, 'Shipped'),
(17, 17, '2025-08-12', 1200.00, 'Pending'),
(18, 18, '2025-08-13', 2000.00, 'Completed'),
(19, 19, '2025-08-13', 1500.00, 'Completed'),
(20, 20, '2025-08-14', 35000.00, 'Pending'),
(21, 21, '2025-08-15', 28000.00, 'Completed');

Select*from Orderss;

-- 13. Paymentss

INSERT INTO Paymentss (OrderID, PaymentDate, Amount, Method, Status) VALUES
(1, '2025-08-01 10:15:00', 1500.00, 'UPI', 'Success'),
(2, '2025-08-01 11:30:00', 2200.00, 'Credit Card', 'Success'),
(3, '2025-08-01 12:45:00', 500.00, 'Debit Card', 'Pending'),
(4, '2025-08-01 14:20:00', 3200.00, 'Net Banking', 'Success'),
(5, '2025-08-01 15:10:00', 1800.00, 'Wallet', 'Failed'),
(6, '2025-08-02 09:50:00', 2500.00, 'UPI', 'Success'),
(7, '2025-08-02 11:00:00', 760.00, 'Debit Card', 'Success'),
(8, '2025-08-02 12:30:00', 4100.00, 'Credit Card', 'Pending'),
(9, '2025-08-02 13:45:00', 1999.00, 'Wallet', 'Success'),
(10, '2025-08-02 15:00:00', 5200.00, 'Net Banking', 'Success'),
(11, '2025-08-03 10:10:00', 860.00, 'UPI', 'Failed'),
(12, '2025-08-03 11:25:00', 3300.00, 'Debit Card', 'Success'),
(13, '2025-08-03 12:40:00', 2700.00, 'Credit Card', 'Success'),
(14, '2025-08-03 14:15:00', 1200.00, 'Wallet', 'Pending'),
(15, '2025-08-03 15:40:00', 4500.00, 'UPI', 'Success'),
(16, '2025-08-04 09:20:00', 510.00, 'Debit Card', 'Success'),
(17, '2025-08-04 10:55:00', 2880.00, 'Credit Card', 'Failed'),
(18, '2025-08-04 12:05:00', 3600.00, 'Net Banking', 'Success'),
(19, '2025-08-04 13:25:00', 640.00, 'Wallet', 'Success'),
(20, '2025-08-04 14:50:00', 2750.00, 'UPI', 'Pending'),
(21, '2025-08-04 16:15:00', 3999.00, 'Credit Card', 'Success');


Select*from Paymentss;

-- 14. Reviews

INSERT INTO Reviews (VendorID, UserID, Rating, Comment, ReviewDate) VALUES
(1, 1, 4.50, 'Great service and quick delivery.', '2024-01-05'),
(2, 2, 3.80, 'Good quality but a bit expensive.', '2024-01-12'),
(3, 3, 5.00, 'Excellent experience, highly recommended!', '2024-01-20'),
(4, 4, 2.50, 'Service was delayed, not satisfied.', '2024-02-02'),
(5, 5, 4.20, 'Nice and clean environment.', '2024-02-08'),
(6, 6, 3.00, 'Average experience, could be better.', '2024-02-14'),
(7, 7, 4.70, 'Very professional and polite staff.', '2024-02-21'),
(8, 8, 2.80, 'Product was damaged during delivery.', '2024-03-01'),
(9, 9, 5.00, 'Absolutely loved it, worth every penny.', '2024-03-05'),
(10, 10, 3.50, 'Decent service, nothing special.', '2024-03-12'),
(11, 11, 4.00, 'Satisfied with the purchase.', '2024-03-20'),
(12, 12, 4.80, 'Outstanding support and quick response.', '2024-03-25'),
(13, 13, 2.20, 'Not happy with the quality provided.', '2024-04-01'),
(14, 14, 4.30, 'Good deals and offers available.', '2024-04-09'),
(15, 15, 3.60, 'Service was okay, can improve a bit.', '2024-04-15'),
(16, 16, 5.00, 'Exceptional, will order again!', '2024-04-22'),
(17, 17, 4.10, 'Prompt delivery and good behavior.', '2024-04-28'),
(18, 18, 3.90, 'Nice experience, overall satisfied.', '2024-05-02'),
(19, 19, 2.70, 'Late delivery, product was fine.', '2024-05-07'),
(20, 20, 4.60, 'Loved the variety and choices.', '2024-05-14'),
(21, 21, 5.00, 'Perfect service, exceeded expectations!', '2024-05-20');


Select*from Reviews;
---------------------------------------------------------------------------------------------------------

Select * from Cities;
SELECT*FROM Users;
Select*from Category;
select*from Vendors;
Select*from HOTEL_LOCATION;
Select*from groceryshop_LOCATION;
Select*from Temple_Location;
Select*from Hospital_Location;
Select*from Construction_mt_Location; 
Select*from Entertainment_places;
Select*from Productss;
Select*from Orderss;
Select*from Paymentss;
Select*from Reviews;

---------------------------------------------------------------------------------------------------------







select *from Cities

Select City_ID, row_number() over(order by (select null)) as rownum
from Cities





