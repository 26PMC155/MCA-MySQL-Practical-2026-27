-- CO2: College Training and Placement Management
-- Day 15: Using IS NULL and IS NOT NULL
-- Objective: Retrieve records with missing information.

USE college_db;


-- Preparation: Make one registration score NULL
-- if registration 1007 still exists.

UPDATE Registrations
SET Score = NULL
WHERE RegistrationID = 1007;


-- 1. Display students whose City is NULL

SELECT *
FROM Students
WHERE City IS NULL;


-- 2. Display students whose City is NOT NULL

SELECT *
FROM Students
WHERE City IS NOT NULL;


-- 3. Display registrations whose Score is NULL

SELECT *
FROM Registrations
WHERE Score IS NULL;


-- 4. Display registrations whose Score is NOT NULL

SELECT *
FROM Registrations
WHERE Score IS NOT NULL;


-- 5. Display students whose CGPA is NULL

SELECT *
FROM Students
WHERE CGPA IS NULL;