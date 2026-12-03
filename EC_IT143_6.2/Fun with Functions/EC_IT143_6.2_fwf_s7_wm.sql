
/*
NAME: EC_IT143_6.2_fwf_s7_wm
PURPOSE: Test the first-name function.
EXPECTED RESULT: 0 rows.

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

WITH FirstNameTest AS
(
    SELECT
        ContactName,
        LEFT(
            ContactName,
            CHARINDEX(' ', ContactName + ' ') - 1
        ) AS ExpectedFirstName,
        dbo.ufn_GetFirstName(ContactName) AS ActualFirstName
    FROM dbo.t_w3_schools_customers
)
SELECT
    ContactName,
    ExpectedFirstName,
    ActualFirstName
FROM FirstNameTest
WHERE ExpectedFirstName <> ActualFirstName
   OR ExpectedFirstName IS NULL
   OR ActualFirstName IS NULL;
GO
