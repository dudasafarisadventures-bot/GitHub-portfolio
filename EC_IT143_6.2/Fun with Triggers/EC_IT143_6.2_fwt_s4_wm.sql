
/*
NAME: EC_IT143_6.2_fwt_s4_wm
PURPOSE: Create a trigger to track the last modified date.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

-- Add LastModified column if it does not exist.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModified') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModified DATETIME NULL;
END;
GO

-- Create the AFTER UPDATE trigger.
CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent the trigger from updating itself repeatedly.
    IF UPDATE(LastModified)
        RETURN;

    UPDATE c
    SET LastModified = GETDATE()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO
