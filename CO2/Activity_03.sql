-- CO2: College Training and Placement Management System
-- Day 03: DELETE Commands
-- Objective: Delete registrations and test foreign keys.

USE college_db;


-- 1. Delete registration using RegistrationID

DELETE FROM Registrations
WHERE RegistrationID = 1001;

-- Verify deletion

SELECT * FROM Registrations
WHERE RegistrationID = 1001;


-- 2. Delete all cancelled registrations

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify cancelled registrations are deleted

SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- 3. Delete registrations belonging to programme 104

DELETE FROM Registrations
WHERE ProgramID = 104;

-- Verify deletion

SELECT * FROM Registrations
WHERE ProgramID = 104;


-- 4. Display remaining registrations

SELECT * FROM Registrations;


-- 5. Attempt to delete a student who has registrations

DELETE FROM Students
WHERE StudentID = 102;

-- Expected result:
-- If the foreign key uses RESTRICT or NO ACTION,
-- MySQL will reject the deletion because student 102
-- still has an associated registration.
--
-- If ON DELETE CASCADE is configured, the associated
-- registration may also be deleted.