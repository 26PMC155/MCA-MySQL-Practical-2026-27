-- CO2: College Training and Placement Management System
-- Day 09: Using DISTINCT
-- Objective: Display unique records from tables.

USE college_db;


-- 1. Display different departments

SELECT DISTINCT Department
FROM Students;


-- 2. Display different cities

SELECT DISTINCT City
FROM Students;


-- 3. Display different registration statuses

SELECT DISTINCT Status
FROM Registrations;


-- 4. Display different semesters

SELECT DISTINCT Semester
FROM Students;


-- 5. Display unique combinations of Department and City

SELECT DISTINCT Department, City
FROM Students;


-- 6. Display different training programmes for which students registered

SELECT DISTINCT ProgramID
FROM Registrations;