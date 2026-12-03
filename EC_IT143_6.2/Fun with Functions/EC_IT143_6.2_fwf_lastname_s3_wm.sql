
/*
NAME: EC_IT143_6.2_fwf_lastname_s3_wm
PURPOSE: Extract the last name from ContactName using an ad hoc query.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS LastName
FROM dbo.t_w3_schools_customers;
GO
