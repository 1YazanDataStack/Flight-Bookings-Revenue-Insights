insert into FactBooking( 
Customer_key ,Date_key ,Flight_key ,Airport_key,
passenger_count ,Base_Fare,Discount ,Tax,
Total_Amount ) 
select 
Dic.Customer_key ,
Did.Date_key ,
Dif.Flight_key ,
Dia.Airport_key,
F.passenger_count ,
F.Base_Fare ,
F.Discount ,
F.Tax ,
F.Total_Amount 
From AirlineAnalytics.dbo.Booking AS F
inner join AirAnalytic.dbo.DimCustomers as Dic on 
Dic.Customer_id = F.Customer_ID 
inner join AirAnalytic.dbo.DimFlights as Dif on 
Dif.Flight_id = f.Flight_ID 
inner join AirAnalytic.dbo.DimAirport as dia on 
dia.Airport_key= F.Destination_Airport
inner join AirAnalytic.dbo.DimDate as Did on 
Did.Date_key = cast(FORMAT( F.Booking_Date , 'yyyyMMdd') as int )


