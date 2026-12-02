-- ============================================================
-- Database : StudentProfilesDB  (Java DB / Apache Derby)
-- NOTE     : Derby has no CREATE DATABASE statement.
--            Create the database in NetBeans first
--            (Services > Databases > Java DB > Create Database...)
--            Database Name: StudentProfilesDB | User: app | Password: app
--            then run this script on that connection.
-- ============================================================

CREATE TABLE Profile (
    studentID    VARCHAR(20)  NOT NULL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    programme    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL,
    hobbies      VARCHAR(255),
    introduction VARCHAR(500)
);

-- Sample data (optional)
INSERT INTO Profile VALUES ('2023123456', 'Ahmad Faiz', 'CS230 - Computer Science', 'faiz@student.uitm.edu.my', 'Coding, Gaming', 'I love building web apps.');
INSERT INTO Profile VALUES ('2023765432', 'Nur Aisyah', 'CS230 - Computer Science', 'aisyah@student.uitm.edu.my', 'Reading, Badminton', 'Final-year student interested in databases.');
INSERT INTO Profile VALUES ('2022987654', 'Lim Wei Jie', 'CS110 - Information Technology', 'weijie@student.uitm.edu.my', 'Photography, Football', 'Hello! I enjoy taking photos and playing football.');
