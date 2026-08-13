
SELECT COUNT(*) AS Original_Count FROM AirlineAnalytics.dbo.Booking;

SELECT COUNT(*) AS Joined_Count 
From AirlineAnalytics.dbo.Booking AS F 
inner join AirAnalytic.dbo.DimCustomers as Dic on Dic.Customer_id = F.Customer_ID
inner join AirAnalytic.dbo.DimFlights as Dif on Dif.Flight_id = f.Flight_ID
inner join AirAnalytic.dbo.DimDate as Did on Did.Date_key = CAST(FORMAT(F.Booking_Date, 'yyyyMMdd') AS INT);