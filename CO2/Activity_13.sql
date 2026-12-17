-- CO2: College Training and Placement Management
-- Day 13: Using ALL
-- Objective: Compare values with all values in a subquery.

USE college_db;


-- 1. Display students whose CGPA is greater than
-- ALL CGPAs of students belonging to BCA department

SELECT *
FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- 2. Display registrations whose score is greater than
-- ALL scores obtained in programme 101

SELECT *
FROM Registrations
WHERE Score > ALL
(
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 101
    AND Score IS NOT NULL
);


-- 3. Display programmes whose fees are greater than
-- ALL fees of programmes conducted by John Mathew

SELECT *
FROM TrainingPrograms
WHERE Fee > ALL
(
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);