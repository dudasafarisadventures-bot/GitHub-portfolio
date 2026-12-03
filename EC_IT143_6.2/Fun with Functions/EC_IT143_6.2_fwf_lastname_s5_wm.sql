
/*
NAME: EC_IT143_6.2_fwf_lastname_s5_wm
PURPOSE: Create a scalar function to extract the last name.

FUNCTION:
dbo.ufn_GetLastName

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.ufn_GetLastName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    -- Find the last space and return the last name.
    RETURN RIGHT(
        @ContactName,
        CHARINDEX(' ', REVERSE(@ContactName) + ' ') - 1
    );
END;
GO
