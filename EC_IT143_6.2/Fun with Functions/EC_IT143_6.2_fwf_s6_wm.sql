
/*
NAME: EC_IT143_6.2_fwf_s6_wm
PURPOSE: Compare the ad hoc query with the scalar function.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,

    -- First name from the ad hoc query
    LEFT(
        ContactName,
        CHARINDEX(' ', ContactName + ' ') - 1
    ) AS FirstName_AdHoc,

    -- First name from the scalar function
    dbo.ufn_GetFirstName(ContactName) AS FirstName_Function

FROM dbo.t_w3_schools_customers;
GO
