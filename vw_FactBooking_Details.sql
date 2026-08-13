CREATE VIEW vw_FactBooking_Details AS
SELECT 
    F.Booking_key,
    F.Customer_key,
    F.Date_key,
    F.Flight_key,
    F.Airport_key,
    F.passenger_count,
    F.Base_Fare,
    F.Discount,
    F.Tax,
    F.Total_Amount
FROM AirlineAnalytics.dbo.FactBooking AS F
INNER JOIN AirlineAnalytics.dbo.DimCustomers AS Dic ON Dic.Customer_key = F.Customer_key
INNER JOIN AirlineAnalytics.dbo.DimFlights AS Dif ON Dif.Flight_key = F.Flight_key
INNER JOIN AirlineAnalytics.dbo.DimDate AS Did ON Did.Date_key = F.Date_key;