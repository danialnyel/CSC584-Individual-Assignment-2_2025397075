-- Database: StudentProfilesDB (Java DB / Derby)
-- Create the database in NetBeans first: Services -> Databases -> Java DB -> Create Database
-- Database Name: StudentProfilesDB | User: app | Password: app

CREATE TABLE Profile (
    studentID VARCHAR(20) NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);