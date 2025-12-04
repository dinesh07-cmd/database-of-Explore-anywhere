CREATE DATABASE EXPLOREANYWHERE
USE EXPLOREANYWHERE;

CREATE TABLE Cities
    (
    City_ID int primary key identity(1,1),
    City_name varchar(500),
    State varchar(500),
    Country varchar(500) default 'India'
    );
   
  
CREATE TABLE Users
    (
    User_ID int primary key identity(1,1),
    Full_name varchar(500) not null,
    Email varchar(500) unique,
    Phone_number varchar(500) unique,
    City_ID int,
    Foreign key (City_ID) references Cities(City_ID)
    );
    
   

CREATE TABLE Category
    (
    Category_ID int primary key identity(1,1),
    Category_name varchar(500) not null,
    City_ID int,
    foreign key (City_ID) references Cities (City_ID)
    );
   
      
CREATE TABLE Vendors
    (
    Vendor_ID int primary key ,
    Ventorname varchar(500) not null,
    Category_ID INT,
    City_ID INT,
    Address varchar(500),
    Contact varchar(255),
    Rating decimal(5,2) check(Rating between 0 and 5),
    Foreign key (Category_ID) references Category(Category_ID),
    Foreign key (City_ID) references Cities(City_ID)
    );

CREATE TABLE HOTEL_LOCATION
    (
    Location_ID int primary key,
    City_ID int,
    Location_name varchar(255),
    Hotel_name varchar(255),
    Room_price decimal(10,2),
    Foreign key(City_ID) REFERENCES Cities(City_ID)
    );

CREATE TABLE groceryshop_LOCATION
    (
    Shop_Location_ID int IDENTITY(1,1),
    City_ID int PRIMARY KEY,
    Location_name varchar(255),
    Shop_name varchar(255),
    Room_price decimal(10,2),
    Location_ID int,
    Foreign key(Location_ID) REFERENCES HOTEL_LOCATION(Location_ID)
    );

CREATE TABLE Temple_Location
    (
    Temple_Location_ID int IDENTITY(1,1),
    City_ID int PRIMARY KEY,
    Location_name varchar(255),
    Temple_name varchar(255),
    Location_ID int,
    Foreign key(Location_ID) REFERENCES groceryshop_LOCATION(City_ID)
    );
    select*from Temple_Location

CREATE TABLE Hospital_Location
    (
    Hospital_Location_ID int IDENTITY(1,1),
    City_ID int PRIMARY KEY,
    Location_name varchar(255),
    Hospital_name varchar(255),
    Location_ID int,
    Foreign key(Location_ID) REFERENCES Temple_Location(City_ID)
    );
    select*from Hospital_Location
CREATE TABLE Construction_mt_Location
    (
    Shop_Location_ID int IDENTITY(1,1),
    City_ID int PRIMARY KEY,
    Location_name varchar(255),
    Hospital_name varchar(255),
    Location_ID int,
    Foreign key(Location_ID) REFERENCES Hospital_Location(City_ID)
    );
    select*from Construction_mt_Location
CREATE TABLE Entertainment_places
     (
    Place_Location_ID int IDENTITY(1,1),
    City_ID int PRIMARY KEY,
    Location_name varchar(255),
    Place_name varchar(255),
    Location_ID int,
    Foreign key(Location_ID) REFERENCES  Construction_mt_Location(City_ID)
    );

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

CREATE TABLE Reviews 
    (
    ReviewID INT PRIMARY KEY IDENTITY(1,1),
    VendorID INT,
    UserID INT,
    Rating DECIMAL(3,2) CHECK (Rating BETWEEN 0 AND 5),
    Comment VARCHAR(300),
    ReviewDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (VendorID) REFERENCES Vendors(Vendor_ID),
    FOREIGN KEY (UserID) REFERENCES Users(User_ID)
    );
  
 Select * from Reviews






   

   

    

    