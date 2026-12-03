
/*
NAME: EC_IT143_6.2_fwt_s3_wm
PURPOSE: Research and test a solution for tracking the last modified date.

SOLUTION:
Use GETDATE() to capture the current date and time.
A trigger can use this value whenever a customer record is updated.

RESEARCH SOURCES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/getdate-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

-- Test the current date and time.
SELECT GETDATE() AS CurrentDateTime;
GO
