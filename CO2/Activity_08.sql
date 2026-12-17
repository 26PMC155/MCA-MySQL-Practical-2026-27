-- CO2: College Training and Placement Management System
-- Day 08: Arithmetic Operators
-- Objective: Calculate revised fees and student performance.

USE college_db;


-- 1. Display programme fee with an additional Rs.500 administrative charge

SELECT
    ProgramName,
    Fee,
    Fee + 500 AS 'Fee With Administrative Charge'
FROM TrainingPrograms;


-- 2. Display programme fee after a 10% increase

SELECT
    ProgramName,
    Fee,
    Fee + (Fee * 0.10) AS 'Fee After 10 Percent Increase'
FROM TrainingPrograms;


-- 3. Display programme fee after a 15% discount

SELECT
    ProgramName,
    Fee,
    Fee - (Fee * 0.15) AS 'Fee After 15 Percent Discount'
FROM TrainingPrograms;


-- 4. Display CGPA multiplied by 10

SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS 'Percentage Equivalent Indicator'
FROM Students;


-- 5. Display CGPA and difference between CGPA and 8.0

SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS 'Difference From 8.0'
FROM Students;


-- 6. Display registration score increased by 5 bonus marks

SELECT
    RegistrationID,
    StudentID,
    Score,
    Score + 5 AS 'Score With Bonus'
FROM Registrations;


-- 7. Display remaining fee after deducting Rs.1000 advance payment

SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS 'Remaining Fee'
FROM TrainingPrograms;