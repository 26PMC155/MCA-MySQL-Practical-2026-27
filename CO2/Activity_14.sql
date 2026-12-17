-- CO2: College Training and Placement Management
-- Day 14: Using LIKE
-- Objective: Search records using patterns.

USE college_db;


-- 1. Display students whose names begin with letter A

SELECT *
FROM Students
WHERE StudentName LIKE 'A%';


-- 2. Display students whose names end with letter a

SELECT *
FROM Students
WHERE StudentName LIKE '%a';


-- 3. Display students whose names contain 'an'

SELECT *
FROM Students
WHERE StudentName LIKE '%an%';


-- 4. Display students whose second character is a

SELECT *
FROM Students
WHERE StudentName LIKE '_a%';


-- 5. Display training programmes whose names contain Java

SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';


-- 6. Display students whose names contain exactly five characters

SELECT *
FROM Students
WHERE StudentName LIKE '_____';