insert into Transcations ( 
TransactionID ,
TransactionDate ,
TransactionType ,
Quantity ) 
select 
TransactionID ,
TransactionDate ,
TransactionType ,
Quantity 
from AdventureWorks2022.Production.TransactionHistory ;
go