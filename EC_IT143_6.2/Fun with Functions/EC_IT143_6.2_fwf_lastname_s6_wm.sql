
/*
NAME: EC_IT143_6.2_fwf_lastname_s6_wm
PURPOSE: Compare the ad hoc query with the last-name function.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,

    -- Last name from the ad hoc query
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS LastName_AdHoc,

    -- Last name from the scalar function
    dbo.ufn_GetLastName(ContactName) AS LastName_Function

FROM dbo.t_w3_schools_customers;
GO
