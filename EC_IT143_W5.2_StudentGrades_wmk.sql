/*
NAME:    StudentGradesDB Analysis
PURPOSE: Answers four questions about students, terms, subjects, and grades.
MODIFICATION LOG:
Ver   Date        Author   Description
-----  ----------  -------  -----------------------------------------
1.0    11/27/2026  WILSON   1. Built this script for EC IT143 deliverable 5.2.

RUNTIME:
0m 1s

NOTES:
Database: StudentGradesDB. Tables used: Student, Term, Grade, Subject.
Data is sample data from the course file.
Questions approved by the instructor.
*/

USE StudentGradesDB;
GO

-- Q1: How many students are in each term?
-- A1: Join Student to Term, then count students grouped by term name.
-- Author: WILSON
SELECT t.TermName,
       COUNT(s.StudentID) AS StudentCount
FROM Student AS s
JOIN Term AS t
    ON s.TermID = t.TermID
GROUP BY t.TermName;

-- Q2: What is the average score for each subject?
-- A2: Join Grade to Subject, then average the scores grouped by subject name.
-- Author: WILSON
SELECT sub.SubjectName,
       ROUND(AVG(g.Score), 2) AS AverageScore
FROM Grade AS g
JOIN Subject AS sub
    ON g.SubjectID = sub.SubjectID
GROUP BY sub.SubjectName;

-- Q3: How many grades are recorded for each student?
-- A3: Count the Grade rows for each student, grouped by StudentID.
-- Author: WILSON
SELECT StudentID,
       COUNT(*) AS GradeCount
FROM Grade
GROUP BY StudentID;

-- Q4: What is the highest score for each subject?
-- A4: Join Grade to Subject, then take the maximum score grouped by subject name.
-- Author: WILSON
SELECT sub.SubjectName,
       MAX(g.Score) AS HighestScore
FROM Grade AS g
JOIN Subject AS sub
    ON g.SubjectID = sub.SubjectID
GROUP BY sub.SubjectName;