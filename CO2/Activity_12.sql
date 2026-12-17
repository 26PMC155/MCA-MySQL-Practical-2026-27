-- CO2: College Training and Placement Management
-- Day 12: Using IN
-- Objective: Retrieve records using multiple values.

USE college_db;


-- 1. Display students belonging to MCA, MBA or BCA

SELECT *
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');


-- 2. Display students from Kottayam, Idukki or Ernakulam

SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 3. Display registrations with Registered or Completed status

SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');


-- 4. Display programmes conducted by either of two trainers

SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Joseph');


-- 5. Display students belonging to Semester 2, 3 or 4

SELECT *
FROM Students
WHERE Semester IN (2, 3, 4);