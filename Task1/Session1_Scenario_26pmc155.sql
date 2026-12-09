/*-- ============================================================
Course       : MySQL Practical
Session      : Task1
Topic        : Designing a Database for "CityCare Hospital"
Author       : Sreelakshmi K H
Date         : 06-12-2026
-- ============================================================
*/

-- Step 1: Create and select the database.
CREATE DATABASE IF NOT EXISTS citycare_db;
USE citycare_db;

-- Remove existing tables in child-to-parent order so that this
-- script can be run again without foreign-key dependency errors.
DROP TABLE IF EXISTS appointment;
DROP TABLE IF EXISTS patient;
DROP TABLE IF EXISTS doctor;
DROP TABLE IF EXISTS department;

-- Step 2 and 3: Create the tables.
-- department_id is the primary key. department_name is also UNIQUE
-- because each department must have a unique name.
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
) ENGINE=InnoDB;

-- Each doctor belongs to exactly one department. The NOT NULL
-- foreign key enforces this relationship; registration_number
-- uniquely identifies each doctor's medical registration.
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    CONSTRAINT fk_doctor_department
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON UPDATE CASCADE
        
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- patient_id is generated automatically. phone_number is UNIQUE,
-- and the CHECK constraint restricts blood_group to standard types.
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(20) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CONSTRAINT chk_patient_blood_group
        CHECK (blood_group IN
            ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
) ENGINE=InnoDB;

-- Each appointment references one existing patient and one existing
-- doctor. appointment_status defaults to 'Scheduled'.
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_appointment_status
        CHECK (appointment_status IN ('Scheduled', 'Completed', 'Cancelled'))
) ENGINE=InnoDB;

-- Step 4: Verify the database structure.
SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

-- Step 5: Insert sample departments.
INSERT INTO department (department_name, floor_number)
VALUES
    ('Cardiology', 2),
    ('Pediatrics', 3);

-- Insert sample doctors. Department IDs 1 and 2 refer to the
-- Cardiology and Pediatrics rows inserted above in this fresh database.
INSERT INTO doctor
    (registration_number, full_name, specialization, email, department_id)
VALUES
    ('MED-2024-001', 'Dr. Anil Kumar', 'Cardiologist',
     'anil.kumar@citycare.example', 1),
    ('MED-2024-002', 'Dr. Meera Nair', 'Pediatrician',
     'meera.nair@citycare.example', 2);

-- Insert sample patients.
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group)
VALUES
    ('Rahul Menon', '1990-04-15', '9876500001', 'O+'),
    ('Ananya Das', '2015-09-22', '9876500002', 'A-');

-- Insert sample appointments. The first row omits the status to
-- demonstrate the default value 'Scheduled'.
INSERT INTO appointment (appointment_datetime, doctor_id, patient_id)
VALUES
    ('2026-12-10 09:30:00', 1, 1),
    ('2026-12-10 11:00:00', 2, 2);

-- Display the inserted records.
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;

-- Step 6: Constraint tests.
-- IMPORTANT: Each statement below is intentionally invalid and is
-- expected to return an error. Run them individually to observe the
-- error messages. Do not remove the comments when submitting.

/*-- TEST 1: Expected foreign-key error (1452).
-- department_id 9999 does not exist in the department table.
INSERT INTO doctor
    (registration_number, full_name, specialization, email, department_id)
VALUES
    ('MED-TEST-001', 'Dr. Invalid Department', 'General Physician',
     'invalid.department@citycare.example', 9999);

-- TEST 2: Expected CHECK constraint error.
-- 'C+' is not one of the permitted standard blood groups.
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group)
VALUES ('Test Invalid Blood Group', '1995-01-01', '9876500091', 'C+');


-- TEST 3: Expected UNIQUE constraint error.
-- This phone number is already assigned to Rahul Menon.
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group)
VALUES ('Test Duplicate Phone', '1992-02-02', '9876500001', 'B+');
*/
-- TEST 4: Expected NOT NULL constraint error.
-- full_name is mandatory, but no value is supplied.
INSERT INTO doctor
    (registration_number, specialization, email, department_id)
VALUES
    ('MED-TEST-002', 'General Physician',
     'missing.name@citycare.example', 1);

-- End of script.
