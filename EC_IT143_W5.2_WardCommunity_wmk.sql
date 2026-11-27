/*
NAME:    WardCommunityDB Analysis
PURPOSE: Answers four questions about ward members and their organizations.
MODIFICATION LOG:
Ver   Date        Author   Description
-----  ----------  -------  -----------------------------------------
1.0    11/27/2026  WILSON   1. Built this script for EC IT143 deliverable 5.2.

RUNTIME:
0m 1s

NOTES:
Database: WardCommunityDB. Tables used: Member, Organization.
Activity, Attendance and Calling are empty in this copy of the database,
so questions that depend on them were not used.
Questions approved by the instructor.
*/

USE WardCommunityDB;
GO

-- Q1: Which member belongs to which organization?
-- A1: Join Member to Organization and list each member with their organization name.
-- Author: WILSON
SELECT m.FullName,
       o.OrganizationName
FROM Member AS m
JOIN Organization AS o
    ON m.OrganizationID = o.OrganizationID
ORDER BY o.OrganizationName, m.FullName;

-- Q2: How many members belong to each organization?
-- A2: Join Member to Organization, then count members per organization name.
-- Author: WILSON
SELECT o.OrganizationName,
       COUNT(m.MemberID) AS MemberCount
FROM Member AS m
JOIN Organization AS o
    ON m.OrganizationID = o.OrganizationID
GROUP BY o.OrganizationName;

-- Q3: Which organization has the most members?
-- A3: Join Member to Organization, count members per organization, and show the highest count first.
-- Author: WILSON
SELECT TOP 1 o.OrganizationName,
       COUNT(m.MemberID) AS MemberCount
FROM Member AS m
JOIN Organization AS o
    ON m.OrganizationID = o.OrganizationID
GROUP BY o.OrganizationName
ORDER BY MemberCount DESC;

-- Q4: Which organizations have exactly 3 members?
-- A4: Join Member to Organization, count members per organization, and keep only counts equal to 3.
-- Author: WILSON
SELECT o.OrganizationName,
       COUNT(m.MemberID) AS MemberCount
FROM Member AS m
JOIN Organization AS o
    ON m.OrganizationID = o.OrganizationID
GROUP BY o.OrganizationName
HAVING COUNT(m.MemberID) = 3;