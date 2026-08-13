CREATE VIEW vw_FactBooking_Analytics AS
SELECT 
    
    SUM(F.Total_Amount) OVER (PARTITION BY F.Customer_key ORDER BY F.Date_key) AS Customer_Running_Revenue,
    
    AVG(F.Total_Amount) OVER (PARTITION BY F.Flight_key) AS Avg_Fare_Per_Flight,
    
    RANK() OVER (PARTITION BY F.Customer_key ORDER BY F.Total_Amount DESC) AS Customer_Booking_Rank,
    
    (F.Discount / NULLIF(F.Total_Amount, 0)) * 100 AS Discount_Percentage
FROM AirAnalytic.dbo.FactBooking AS F
INNER JOIN AirAnalytic.dbo.DimCustomers AS Dic ON Dic.Customer_key = F.Customer_key
INNER JOIN AirAnalytic.dbo.DimFlights AS Dif ON Dif.Flight_key = F.Flight_key;