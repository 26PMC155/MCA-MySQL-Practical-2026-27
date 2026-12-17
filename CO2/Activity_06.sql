-- CO2: College Training and Placement Management System
-- Day 06: Transaction Management - ROLLBACK
-- Objective: Undo incorrect changes using ROLLBACK.

USE college_db;


-- 1. Display the current fee of programme 102

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- 2. Start a transaction

START TRANSACTION;


-- 3. Update the fee to an incorrect amount

UPDATE TrainingPrograms
SET Fee = 10000
WHERE ProgramID = 102;


-- 4. Display the modified fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- 5. Undo the incorrect update

ROLLBACK;


-- 6. Verify that the original fee is restored

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- 7. Start another transaction

START TRANSACTION;


-- 8. Increase the fee by 500

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 102;


-- 9. Verify the updated fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;


-- 10. Permanently save the update

COMMIT;


-- 11. Verify the committed fee

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;