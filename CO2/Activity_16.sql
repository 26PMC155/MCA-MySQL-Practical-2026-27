-- CO2: College Training and Placement Management
-- Day 16: Using AND
-- Objective: Retrieve records using multiple conditions.

USE college_db;


-- 1. Display MCA students whose CGPA is greater than 7.5

SELECT *
FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';


-- 2. Display students whose CGPA is greater than 8.0
-- and who belong to Semester 2

SELECT *
FROM Students
WHERE CGPA > 8.0
AND Semester = 2;


-- 3. Display students from Kottayam
-- whose CGPA is greater than 7.0

SELECT *
FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;


-- 4. Display completed registrations
-- whose score is greater than 70

SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;