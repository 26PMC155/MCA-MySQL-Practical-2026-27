/*
--------------------------------------------------
Course       : MCA MySQL Practical
Session      : Session 1
Topic        : Library Database
Purpose      : Create BOOK and MEMBER tables
Author       : Sreelakshmi K H
Register No  : 26PMC155
Date         : 02-12-2026
--------------------------------------------------
*/


CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(30) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);


CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;

SELECT DATABASE();