-- Active: 1794315797296@@127.0.0.1@3306
CREATE DATABASE students_db;
USE students_db;

CREATE TABLE students(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    grade VARCHAR(10)
)