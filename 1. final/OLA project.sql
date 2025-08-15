use ola;
select * from bookings;
-- Handling Missing Data
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN C_TAT IS NULL THEN 1 ELSE 0 END) AS null_ctat
FROM bookings;

-- Replace NULL Payment_Method with Unknown
UPDATE bookings
SET Payment_Method = 'Unknown'
WHERE Payment_Method IS NULL;
-- C_TAT Fill with average
SET SQL_SAFE_UPDATES = 0;
UPDATE bookings
JOIN (SELECT AVG(C_TAT) AS avg_val FROM bookings WHERE C_TAT IS NOT NULL) AS avg_table
SET bookings.C_TAT = avg_table.avg_val
WHERE bookings.C_TAT IS NULL;
-- V_TAT Fill with average
update bookings
join ( select round(avg(V_TAT),2) as avg_val from bookings where V_TAT is not null) as avg_table
set bookings.V_TAT = avg_table.avg_val
where bookings.V_TAT is null;
-- Driver_Ratings Fill with average
update bookings
join (select avg(Driver_Ratings) as avg_val from bookings where Driver_Ratings is null) as avg_table
set bookings.Driver_Ratings = avg_table.avg_val
where bookings.Driver_Ratings is null;
-- Canceled_Rides_by_Customer Fill with Not Provided
UPDATE bookings
SET Canceled_Rides_by_Customer = 'Not Provided'
WHERE Canceled_Rides_by_Customer IS NULL;
-- Canceled_Rides_by_Driver	Fill with 0
UPDATE bookings
SET Canceled_Rides_by_Driver = 0
WHERE Canceled_Rides_by_Driver IS NULL;
-- Incomplete_Rides_Reason	Fill with Reason Not Provided
UPDATE bookings
SET Incomplete_Rides_Reason = 'Reason Not Provided'
WHERE Incomplete_Rides_Reason IS NULL;

-- 1. Retrieve all successful bookings:
SELECT * FROM bookings WHERE Booking_Status = 'Success';

-- 2. Find the average ride distance for each vehicle type:
SELECT Vehicle_Type, round( AVG(Ride_Distance),1) as avg_distance FROM bookings GROUP BY
Vehicle_Type;
-- 3. Get the total number of cancelled rides by customers:
select count(*) as canceld_ride_customer from bookings where Booking_Status = 'cancelled rides by customer'
-- 4. List the top 5 customers who booked the highest number of rides:
select Customer_ID, count(Booking_ID) as total_rides from bookings group by
Customer_ID order by total_rides Desc Limit 5;
-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
select count(*) from bookings where canceled_Rides_by_Driver = 'Personal & Car related issue';
-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
select max(Driver_ratings) as max_rating, min(Driver_ratings) as min_rating from bookings
where vehicle_Type = 'Prime Sedan';
-- 7. Retrieve all rides where payment was made using UPI:
select * from bookings where Payment_Method = 'UPI';
-- 8. Find the average customer rating per vehicle type:
select  Vehicle_Type, round(avg(Customer_rating),0) as avg_customer_ratings from bookings
group by Vehicle_Type;
-- 9. Calculate the total booking value of rides completed successfully:
select sum(Booking_Value) as total_successful_value from bookings 
where Booking_Status = 'Success';
-- 10. List all incomplete rides along with the reason:
select Booking_ID, Incomplete_Rides from bookings 
where Incomplete_Rides = 'Yes';






