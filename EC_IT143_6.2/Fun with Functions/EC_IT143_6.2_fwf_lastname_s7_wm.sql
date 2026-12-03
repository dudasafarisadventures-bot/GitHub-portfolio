
/*
NAME: EC_IT143_6.2_fwf_lastname_s7_wm
PURPOSE: Test the last-name function.
EXPECTED RESULT: 0 rows.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

WITH LastNameTest AS
(
    SELECT
        ContactName,
        RIGHT(
            ContactName,
            CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
        ) AS ExpectedLastName,
        dbo.ufn_GetLastName(ContactName) AS ActualLastName
    FROM dbo.t_w3_schools_customers
)
SELECT
    ContactName,
    ExpectedLastName,
    ActualLastName
FROM LastNameTest
WHERE ExpectedLastName <> ActualLastName
   OR ExpectedLastName IS NULL
   OR ActualLastName IS NULL;
GO
