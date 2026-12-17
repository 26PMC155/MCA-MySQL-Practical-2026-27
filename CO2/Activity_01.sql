USE college_db;
-- Activity: Create Students table

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50) NOT NULL,
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);
-- Activity: Create TrainingPrograms table

CREATE TABLE TrainingPrograms
(
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2) NOT NULL,
    Duration VARCHAR(30)
);
-- Activity: Create Registrations table

CREATE TABLE Registrations
(
    RegistrationID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    ProgramID INT NOT NULL,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score INT,

    CONSTRAINT fk_registration_student
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

    CONSTRAINT fk_registration_program
    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
-- Activity: Create ScholarshipStudents table

CREATE TABLE ScholarshipStudents
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);
-- CO2: College Training and Placement Management System
-- Day 01: INSERT Commands
-- Objective: Insert students, training programmes and registrations.

USE college_db;

-- 1. Insert 10 student records

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Arun Kumar', 'Male', 'MCA', 2, 8.5, 'Kottayam'),
(102, 'Meera Nair', 'Female', 'MBA', 3, 9.0, 'Idukki'),
(103, 'Rahul Das', 'Male', 'BCA', 4, 7.2, 'Ernakulam'),
(104, 'Anjali Menon', 'Female', 'MCA', 2, 6.8, 'Kottayam'),
(105, 'Vishnu Raj', 'Male', 'BBA', 3, 7.8, 'Idukki'),
(106, 'Priya Sharma', 'Female', 'MBA', 4, 7.1, 'Ernakulam'),
(107, 'Akhil Thomas', 'Male', 'MCA', 2, 8.2, 'Kumily'),
(108, 'Sneha Paul', 'Female', 'BCA', 3, 6.5, 'Kottayam'),
(109, 'Adithya S', 'Male', 'BBA', 4, 7.9, 'Idukki'),
(110, 'Divya Mohan', 'Female', 'MCA', 2, 7.4, 'Ernakulam');


-- 2. Insert 4 training programmes

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(101, 'Python Programming', 'John Mathew', 5000, '30 Days'),
(102, 'Java Development', 'Anu Joseph', 6000, '45 Days'),
(103, 'Web Development', 'Rahul George', 4500, '30 Days'),
(104, 'Data Science', 'John Mathew', 8000, '60 Days');


-- 3. Insert 12 student registrations

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(1001, 101, 101, '2026-12-01', 'Registered', 75),
(1002, 102, 102, '2026-12-02', 'Completed', 85),
(1003, 103, 103, '2026-12-03', 'Cancelled', NULL),
(1004, 104, 104, '2026-12-04', 'Registered', 60),
(1005, 105, 101, '2026-12-05', 'Completed', 90),
(1006, 106, 102, '2026-12-06', 'Cancelled', NULL),
(1007, 107, 103, '2026-12-07', 'Registered', 80),
(1008, 108, 104, '2026-12-08', 'Completed', 70),
(1009, 109, 101, '2026-12-09', 'Registered', 65),
(1010, 110, 102, '2026-12-10', 'Completed', 88),
(1011, 101, 103, '2026-12-11', 'Cancelled', NULL),
(1012, 103, 104, '2026-12-12', 'Registered', 55);


-- 4. Verify inserted student records

SELECT * FROM Students;


-- 5. Verify inserted training programmes

SELECT * FROM TrainingPrograms;


-- 6. Verify inserted registrations

SELECT * FROM Registrations;