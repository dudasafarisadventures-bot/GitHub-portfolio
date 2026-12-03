
/*
NAME: EC_IT143_6.2_fwf_s3_wm
PURPOSE: Extract the first name from ContactName.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
