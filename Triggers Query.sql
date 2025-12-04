CREATE TABLE audit_cities
    (
    audit_ID int primary key identity(1,1),
    City_ID int,
    City_name varchar(500),
    State varchar(500),
    Country varchar(500),
    City_date date
    ); 
    drop table audit_cities


create trigger trg_after_insert_Cities on Cities 
after insert 
as 
BEGIN
  insert into audit_cities (City_ID,City_name,State,Country,City_date)

  select 
       City_ID,'new city name='+cast(City_ID as varchar), State,Country,getdate()
  from inserted
END


drop trigger trg_after_insert_Cities

select * from audit_cities


INSERT INTO Cities (City_name, State, Country)
VALUES ('New York', 'New York', 'USA'),
       ('London', 'England', 'UK'),
       ('Sydney', 'New South Wales', 'Australia'),
       ('Tokyo', 'Kanto', 'Japan'),
       ('Paris', 'Île-de-France', 'France'),
       ('Dubai', 'Dubai', 'UAE'),
       ('Toronto', 'Ontario', 'Canada'),
       ('Rio de Janeiro', 'Rio de Janeiro', 'Brazil'),
       ('Cape Town', 'Western Cape', 'South Africa');


select *from Cities;
select * from audit_cities;