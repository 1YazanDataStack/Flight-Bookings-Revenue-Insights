CREATE PROCEDURE sp_UpsertCustomer
    @Customer_id INT,
    @City NVARCHAR(50),
    @Email NVARCHAR(50)
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
    IF EXISTS (SELECT 1 FROM DimCustomers WHERE Customer_id = @Customer_id)
        BEGIN
            
            UPDATE DimCustomers
            SET City = @City,
                Email = @Email
            WHERE Customer_id = @Customer_id;
        END
        ELSE
        BEGIN
            INSERT INTO DimCustomers (Customer_id, City, Email)
            VALUES (@Customer_id, @City, @Email);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;