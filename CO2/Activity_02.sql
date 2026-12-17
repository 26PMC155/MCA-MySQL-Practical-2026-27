-- CO2: College Training and Placement Management System
-- Day 02: UPDATE Commands
-- Objective: Update existing records.

USE college_db;


-- 1. Change the city of student 101

UPDATE Students
SET City = 'Ernakulam'
WHERE StudentID = 101;

-- Verify city update

SELECT * FROM Students
WHERE StudentID = 101;


-- 2. Update CGPA of student 106

UPDATE Students
SET CGPA = 8.0
WHERE StudentID = 106;

-- Verify CGPA update

SELECT * FROM Students
WHERE StudentID = 106;


-- 3. Increase the fee of programme 102 by 10%

UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 102;

-- Verify fee update

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;


-- 4. Change registration status from Registered to Completed

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 1001;

-- Verify registration status

SELECT * FROM Registrations
WHERE RegistrationID = 1001;


-- 5. Update scores of all students registered for programme 101

UPDATE Registrations
SET Score = Score + 5
WHERE ProgramID = 101;

-- Verify updated scores

SELECT * FROM Registrations
WHERE ProgramID = 101;


-- 6. Update status of all registrations belonging to programme 103

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 103;

-- Verify updated registration status

SELECT * FROM Registrations
WHERE ProgramID = 103;