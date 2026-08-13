update Booking 
set Total_Amount = (Base_Fare + Tax ) - Discount  
WHERE Total_Amount < 0 ;
GO