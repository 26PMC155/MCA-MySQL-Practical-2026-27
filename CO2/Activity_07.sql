-- CO2: College Training and Placement Management System
-- Day 07: Simple SELECT Statements
-- Objective: Retrieve student, programme and registration details.

USE college_db;


-- 1. Display all records from Students table

SELECT * FROM Students;


-- 2. Display all records from TrainingPrograms table

SELECT * FROM TrainingPrograms;


-- 3. Display all records from Registrations table

SELECT * FROM Registrations;


-- 4. Display StudentName, Department and CGPA

SELECT StudentName, Department, CGPA
FROM Students;


-- 5. Display ProgramName and Fee

SELECT ProgramName, Fee
FROM TrainingPrograms;


-- 6. Display StudentID, ProgramID and Status

SELECT StudentID, ProgramID, Status
FROM Registrations;


-- 7. Display student names and CGPAs using column aliases

SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Academic Performance'
FROM Students;