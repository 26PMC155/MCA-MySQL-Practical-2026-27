-- CO2: College Training and Placement Management System
-- Day 05: Transaction Management - COMMIT
-- Objective: Permanently save changes using COMMIT.

USE college_db;


-- 1. Display existing fee of programme 101

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;


-- 2. Start a transaction

START TRANSACTION;


-- 3. Increase programme fee by 500

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 101;


-- 4. Verify updated fee before committing

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;


-- 5. Permanently save the change

COMMIT;


-- 6. Verify the committed change

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;