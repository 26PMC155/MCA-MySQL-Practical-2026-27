/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Department table creation
Purpose      : Creates a Department table to maintain
college department information.
Author       : Sreelakshmi K H
Date         : 02-12-2026
--------------------------------------------------
*/

SELECT DATABASE();
USE college_db;

CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

SHOW TABLES;
DESCRIBE department;
select * from department;



