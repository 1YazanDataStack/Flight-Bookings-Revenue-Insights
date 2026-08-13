Insert Into DimFlights
(Flight_id,
 Flight_Number,
 Aircraft ) 
Select 
 Flight_id ,
 Flight_Number ,
 Aircraft_Type
From AirlineAnalytics.dbo.Flights_Raw;