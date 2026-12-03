
/*
NAME: EC_IT143_6.2_fwf_s5_wm
PURPOSE: Create a scalar function to extract the first name.

FUNCTION:
dbo.ufn_GetFirstName

AUTHOR: Wilson Marco
DATE: 12/03/2026
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.ufn_GetFirstName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    -- Find the first space and return the first name.
    RETURN LEFT(
        @ContactName,
        CHARINDEX(' ', @ContactName + ' ') - 1
    );
END;
GO
