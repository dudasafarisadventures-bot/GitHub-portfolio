
/*
NAME: EC_IT143_6.2_fwf_s4_wm
PURPOSE: Research and test a solution for extracting first names.

SOLUTION:
Use CHARINDEX to locate the first space.
Use LEFT to extract the first name.

RESEARCH SOURCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    CHARINDEX(' ', ContactName + ' ') AS SpacePosition,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
