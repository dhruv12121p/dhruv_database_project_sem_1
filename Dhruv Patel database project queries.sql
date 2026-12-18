use spjain1;
select * from car_rental_all_data;
select * from customers;
select * from bookings;
select Brand, Model, DailyRate from car_rental_all_data 
where BookingStatus = 'Completed' and DailyRate < 3000 order by DailyRate asc;
select brand, model from car_rental_all_data
where brand like '%Hyundai';
select BookingID, CustomerName, Model, PickupDate, BookingStatus, Category from car_rental_all_data	
where PickupDate between '2026-11-01' and '2026-11-15'
and BookingStatus in ('Completed', 'Confirmed') order by PickupDate;
select sum(TotalAmount) as TotalAmount, sum(AmountPaid) as AmountCollected,
 (sum(TotalAmount)-sum(AmountPaid)) as RemainingAmount from car_rental_all_data;
select round(avg(datediff(ReturnDate, PickupDate)), 2) as AvgBookingDays from car_rental_all_data;
select c.City, count(b.BookingID) as NumBookings
from Customers c join Bookings b on b.CustomerID = c.CustomerID
group by c.City order by NumBookings desc;
select CustomerID, count(*) as NumBookings
from Bookings group by CustomerID having count(*) > 2;
select b.BookingID, c.FullName, b.Model from Bookings b
inner join Customers c on b.CustomerID = c.CustomerID;
select c.FullName, b.BookingID, b.AmountPaid from Bookings b
inner join Customers c on b.CustomerID = c.CustomerID where b.AmountPaid > 0;
SELECT c.FullName, b.BookingID from Customers c 
left join Bookings b on c.CustomerID = b.CustomerID;
select distinct Model, DailyRate from Bookings
where DailyRate > (select avg(DailyRate) from Bookings);
select BookingID, CustomerID, TotalAmount from Bookings
where TotalAmount > (select avg(TotalAmount) from Bookings);