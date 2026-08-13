USE [AirAnalytic]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[FactBooking](
	[Booking_key] [int] IDENTITY(1,1) NOT NULL,
	[Customer_key] [int] NOT NULL,
	[Date_key] [int] NOT NULL,
	[Flight_key] [int] NOT NULL,
	[Airport_key] [int] NOT NULL,
	[passenger_count] [int] NOT NULL,
	[Base_Fare] [decimal](10, 2) NOT NULL,
	[Discount] [decimal](10, 2) NULL,
	[Tax] [decimal](10, 2) NULL,
	[Total_Amount] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[Booking_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[FactBooking]  WITH CHECK ADD  CONSTRAINT [FactBooking_DimAirport] FOREIGN KEY([Airport_key])
REFERENCES [dbo].[DimAirport] ([Airport_key])
GO

ALTER TABLE [dbo].[FactBooking] CHECK CONSTRAINT [FactBooking_DimAirport]
GO

ALTER TABLE [dbo].[FactBooking]  WITH CHECK ADD  CONSTRAINT [FactBooking_DimCustomers] FOREIGN KEY([Customer_key])
REFERENCES [dbo].[DimCustomers] ([Customer_key])
GO

ALTER TABLE [dbo].[FactBooking] CHECK CONSTRAINT [FactBooking_DimCustomers]
GO

ALTER TABLE [dbo].[FactBooking]  WITH CHECK ADD  CONSTRAINT [FactBooking_DimDate] FOREIGN KEY([Date_key])
REFERENCES [dbo].[DimDate] ([Date_key])
GO

ALTER TABLE [dbo].[FactBooking] CHECK CONSTRAINT [FactBooking_DimDate]
GO

ALTER TABLE [dbo].[FactBooking]  WITH CHECK ADD  CONSTRAINT [FactBooking_DimFlights] FOREIGN KEY([Flight_key])
REFERENCES [dbo].[DimFlights] ([Flight_key])
GO

ALTER TABLE [dbo].[FactBooking] CHECK CONSTRAINT [FactBooking_DimFlights]
GO


