-- 1️⃣ Create Database
CREATE DATABASE StudentManagement;
USE StudentManagement;

-- 2️⃣ Create Table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    Grade VARCHAR(10),
    MathScore INT,
    ScienceScore INT,
    EnglishScore INT
);

-- 3️⃣ Insert 10 Records
INSERT INTO Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore) VALUES
('Sneha', 'Female', 21, 'A', 85, 90, 88),
('Rahul', 'Male', 22, 'B', 70, 65, 75),
('Aman', 'Male', 20, 'A', 95, 92, 89),
('Neha', 'Female', 21, 'B', 60, 72, 68),
('Riya', 'Female', 22, 'A', 88, 91, 93),
('Karan', 'Male', 23, 'C', 55, 60, 58),
('Pooja', 'Female', 20, 'B', 78, 80, 82),
('Arjun', 'Male', 21, 'A', 92, 89, 94),
('Simran', 'Female', 22, 'C', 65, 70, 60),
('Vikas', 'Male', 23, 'B', 75, 78, 72);

-- 4️⃣ Show all student details
SELECT * FROM Students;

-- 5️⃣ Average score in each subject
SELECT 
    AVG(MathScore) AS Avg_Math,
    AVG(ScienceScore) AS Avg_Science,
    AVG(EnglishScore) AS Avg_English
FROM Students;

-- 6️⃣ Top performer (highest total score)
SELECT *,
(MathScore + ScienceScore + EnglishScore) AS TotalScore
FROM Students
ORDER BY TotalScore DESC
LIMIT 1;

-- 7️⃣ Count students per grade
SELECT Grade, COUNT(*) AS Total_Students
FROM Students
GROUP BY Grade;

-- 8️⃣ Average score by gender
SELECT Gender,
AVG(MathScore + ScienceScore + EnglishScore)/3 AS AvgScore
FROM Students
GROUP BY Gender;

-- 9️⃣ Students with Math score > 80
SELECT * FROM Students
WHERE MathScore > 80;

-- 🔟 Update a student's grade
UPDATE Students
SET Grade = 'A'
WHERE Name = 'Rahul';
