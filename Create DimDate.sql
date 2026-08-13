USE [AirAnalytic]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[DimDate](
	[Date_key] [int] NOT NULL,
	[FullDate] [date] NOT NULL,
	[Day] [int] NOT NULL,
	[DayName] [varchar](30) NOT NULL,
	[Week] [int] NOT NULL,
	[Month] [int] NOT NULL,
	[MonthName] [varchar](30) NOT NULL,
	[Year] [int] NOT NULL,
	[Week_Of_Month] [int] NOT NULL,
	[Month_Of_Year] [int] NOT NULL,
	[Quarter] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Date_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


