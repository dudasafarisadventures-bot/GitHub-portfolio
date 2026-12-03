
/*
NAME: EC_IT143_6.2_fwt_by_s5_wm
PURPOSE: Test the last modified by trigger.

EXPECTED RESULT:
LastModifiedBy should display the current SQL Server user.
LastModified should display the current date and time.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

-- Update a customer record to activate the triggers.
UPDATE dbo.t_w3_schools_customers
SET ContactName = ContactName
WHERE CustomerID = 1;
GO

-- Check the modification details.
SELECT
    CustomerID,
    ContactName,
    LastModified,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO
