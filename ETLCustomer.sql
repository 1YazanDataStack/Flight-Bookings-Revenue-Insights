Insert Into DimCustomers
(Customer_id,
 City,
 Email ) 
Select 
 Customer_id ,
 City  ,
 Email 
From AirlineAnalytics.dbo.Customers_Raw ;