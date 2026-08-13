Alter Table FactBooking 
Add Constraint FactBooking_DimAirport Foreign Key (Airport_key)
references DimAirport (Airport_key) ;
-----------------------------------------------------------------------------------------------------
Alter Table FactBooking 
Add Constraint FactBooking_DimCustomers Foreign Key (Customer_key)
references DimCustomers (Customer_key) ;
---------------------------------------------------------------------------------------------------------
Alter Table FactBooking 
Add Constraint FactBooking_DimFlights Foreign Key (Flight_key)
references DimFlights (Flight_key) ;
----------------------------------------------------------------------------------------------------
Alter Table FactBooking 
Add Constraint FactBooking_DimDate Foreign Key (Date_key) 
references DimDate (Flight_key) ;
-------------------------------------------------------------------------------------------------------