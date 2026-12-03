
/*
NAME: EC_IT143_6.2_fwf_lastname_s4_wm
PURPOSE: Research and test a solution for extracting last names.

SOLUTION:
Use REVERSE to search from the end of ContactName.
Use CHARINDEX to locate the space.
Use RIGHT to extract the last name.

RESEARCH SOURCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    REVERSE(ContactName) AS ReversedName,
    CHARINDEX(' ', REVERSE(ContactName) + ' ') AS SpacePosition,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS LastName
FROM dbo.t_w3_schools_customers;
GO
