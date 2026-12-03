
/*
NAME: EC_IT143_6.2_fwt_by_s3_wm
PURPOSE: Research and test a solution for identifying the user
who modifies a customer record.

SOLUTION:
Use SUSER_SNAME() to return the current SQL Server login name.
A trigger can save this value whenever a customer record is updated.

RESEARCH SOURCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-sname-transact-sql

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

-- Test the current SQL Server login name.
SELECT SUSER_SNAME() AS CurrentSQLUser;
GO
