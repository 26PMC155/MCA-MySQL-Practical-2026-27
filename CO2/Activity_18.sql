-- CO2: College Training and Placement Management
-- Day 18: Using NOT
-- Objective: Exclude records based on conditions.

USE college_db;


-- 1. Display students who do not belong to MCA

SELECT *
FROM Students
WHERE NOT Department = 'MCA';


-- 2. Display registrations whose status is not Cancelled

SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';


-- 3. Display students whose CGPA is not between 6.0 and 8.0

SELECT *
FROM Students
WHERE NOT (CGPA BETWEEN 6.0 AND 8.0);


-- 4. Display students who are not from Kottayam or Idukki

SELECT *
FROM Students
WHERE City NOT IN ('Kottayam', 'Idukki');


-- 5. Display training programmes whose fees are not
-- between Rs.3000 and Rs.8000

SELECT *
FROM TrainingPrograms
WHERE NOT (Fee BETWEEN 3000 AND 8000);