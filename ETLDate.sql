DECLARE @StartDate DATE = '2024-01-01';
DECLARE @EndDate DATE = '2027-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate (
        Date_key,
        FullDate,
        Day,
        DayName,
        Week,
        Month,
        MonthName,
        Year,
        Week_Of_Month,
        Month_Of_Year,
        Quarter
    )
    SELECT 
        -- Date_key بصيغة رقمية مثل 20260810
        CAST(FORMAT(@StartDate, 'yyyyMMdd') AS INT),
        @StartDate,
        DAY(@StartDate),
        DATENAME(WEEKDAY, @StartDate),
        DATEPART(WEEK, @StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        YEAR(@StartDate),
        -- حساب رقم الأسبوع ضمن الشهر بشكل تقريبي
        (DAY(@StartDate) - 1) / 7 + 1,
        MONTH(@StartDate),
        DATENAME(QUARTER, @StartDate);

    -- الانتقال لليوم التالي
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END