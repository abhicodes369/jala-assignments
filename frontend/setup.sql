-- Run once in MySQL to create the data for angularjs/4-mysql.html
CREATE DATABASE IF NOT EXISTS jala;
USE jala;

CREATE TABLE IF NOT EXISTS students (
  id    INT PRIMARY KEY,
  name  VARCHAR(50) NOT NULL,
  city  VARCHAR(50),
  marks INT
);

INSERT IGNORE INTO students (id, name, city, marks) VALUES
  (1, 'Ravi', 'Pune', 78),
  (2, 'Asha', 'Hyderabad', 91),
  (3, 'John', 'Chennai', 66),
  (4, 'Meena', 'Delhi', 84);
