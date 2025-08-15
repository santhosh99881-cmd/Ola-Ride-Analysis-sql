OLA Booking Analysis – Project Asset Documentation
===================================================

1. Project Overview
-------------------
This project analyzes Ola ride booking data to find insights into:
- Booking trends
- Cancellation patterns
- Ratings (drivers and customers)
- Payment method usage
- Revenue and ride success rates
- Vehicle type performance

The SQL script connects to the "ola" database and performs:
1. Data cleaning (handling missing and null values)
2. Data transformation
3. Execution of 10 specific business analysis queries

---------------------------------------------------

2. Dataset & Schema (Inferred from SQL)
----------------------------------------
Table: bookings

Columns:
- Booking_ID (Unique booking identifier)
- Customer_ID (Unique customer identifier)
- Vehicle_Type (Type of vehicle booked)
- Ride_Distance (Distance of ride in km)
- Booking_Status (Success, Cancelled by Customer, etc.)
- Payment_Method (UPI, Cash, Card, Unknown)
- Booking_Value (Fare amount)
- Driver_Ratings (Rating given to driver)
- Customer_Rating (Rating given by driver to customer)
- C_TAT (Customer turn-around time)
- V_TAT (Vehicle turn-around time)
- Canceled_Rides_by_Customer (Reason or status)
- Canceled_Rides_by_Driver (Reason or status)
- Incomplete_Rides (Yes/No)
- Incomplete_Rides_Reason (Text reason)

---------------------------------------------------

3. Data Cleaning & Preprocessing Steps
--------------------------------------
Queries from OLA-project.sql show:
- Checked for NULL values in C_TAT
- Payment_Method NULL → replaced with 'Unknown'
- C_TAT NULL → replaced with average of available values
- V_TAT NULL → replaced with rounded average (2 decimals)
- Driver_Ratings NULL → replaced with average driver rating
- Canceled_Rides_by_Customer NULL → replaced with 'Not Provided'
- Canceled_Rides_by_Driver NULL → replaced with 0
- Incomplete_Rides_Reason NULL → replaced with 'Reason Not Provided'

---------------------------------------------------

4. Business Questions & SQL Mapping
------------------------------------
1. Retrieve all successful bookings
   → WHERE Booking_Status = 'Success'

2. Average ride distance by vehicle type
   → GROUP BY Vehicle_Type, calculate AVG(Ride_Distance)

3. Count total rides cancelled by customers
   → WHERE Booking_Status = 'cancelled rides by customer'

4. Top 5 customers by booking count
   → ORDER BY total_rides DESC LIMIT 5

5. Count rides cancelled by drivers for personal/car issues
   → WHERE Canceled_Rides_by_Driver = 'Personal & Car related issue'

6. Find max and min driver ratings for Prime Sedan
   → WHERE Vehicle_Type = 'Prime Sedan'

7. Retrieve all UPI payment rides
   → WHERE Payment_Method = 'UPI'

8. Average customer rating per vehicle type
   → GROUP BY Vehicle_Type, calculate AVG(Customer_Rating)

9. Total booking value for successful rides
   → WHERE Booking_Status = 'Success', SUM(Booking_Value)

10. List incomplete rides with reasons
    → WHERE Incomplete_Rides = 'Yes'

---------------------------------------------------

5. Example Query Explanation
-----------------------------
Max & Min driver ratings for Prime Sedan:
SELECT MAX(Driver_ratings) AS max_rating, MIN(Driver_ratings) AS min_rating
FROM bookings
WHERE Vehicle_Type = 'Prime Sedan';

Purpose: Identify best and worst-rated driver experiences for a specific premium vehicle category.

---------------------------------------------------

6. Key Analysis Insights Possible
----------------------------------
- Identify high and low performing vehicle types
- Determine customer loyalty (top 5 customers)
- Understand cancellation causes (driver/customer initiated)
- Assess revenue from only successful rides
- Rate drivers and customers for service improvement
- Track preferred payment methods
- Monitor incomplete ride cases

---------------------------------------------------

7. Project Deliverables
------------------------
- Cleaned bookings dataset (no critical NULLs)
- Full SQL cleaning + analysis script (OLA-project.sql)
- Project overview & methodology document (OLA_Project_Documentation.docx)
- Result outputs of 10 analysis queries
- Recommended visual dashboards (PowerBI/Tableau/Excel)

---------------------------------------------------
RECOMMENDATION:
For reporting, include:
- Before/After missing value snapshots
- Query outputs as tables
- Visualizations for distance, revenue, cancellations, ratings
