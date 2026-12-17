-- CO2: College Training and Placement Management System
-- Day 04: INSERT Using Subquery
-- Objective: Insert scholarship-eligible students.

USE college_db;


-- 1. Create ScholarshipStudents table

CREATE TABLE IF NOT EXISTS ScholarshipStudents
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);


-- 2. Insert students whose CGPA is 8.0 or above

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;


-- 3. Display scholarship students

SELECT * FROM ScholarshipStudents;


-- 4. Update CGPA of student 105 to make the student eligible

UPDATE Students
SET CGPA = 8.1
WHERE StudentID = 105;


-- Verify updated CGPA

SELECT * FROM Students
WHERE StudentID = 105;


-- 5. Insert newly eligible students

-- NOT EXISTS prevents duplicate StudentID entries.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS
(
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);


-- 6. Verify final scholarship records

SELECT * FROM ScholarshipStudents;