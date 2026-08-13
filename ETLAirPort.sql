Insert Into DimAirport
(Airport_City,
 Country,
 Region ) 
Select 
 Airport_City ,
 Country  ,
 Region 
From AirlineAnalytics.dbo.Airports_Ref ;


