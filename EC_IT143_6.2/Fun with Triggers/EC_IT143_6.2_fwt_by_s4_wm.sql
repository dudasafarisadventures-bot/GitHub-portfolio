
/*
NAME: EC_IT143_6.2_fwt_by_s4_wm
PURPOSE: Create a trigger to track who last modified a customer record.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

-- Add LastModifiedBy column if it does not exist.
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy NVARCHAR(128) NULL;
END;
GO

-- Update the date trigger to prevent trigger conflicts.
CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(LastModified) OR UPDATE(LastModifiedBy)
        RETURN;

    UPDATE c
    SET LastModified = GETDATE()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO

-- Create the last modified by trigger.
CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModifiedBy
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(LastModified) OR UPDATE(LastModifiedBy)
        RETURN;

    UPDATE c
    SET LastModifiedBy = SUSER_SNAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO
