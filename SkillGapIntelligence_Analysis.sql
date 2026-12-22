USE SkillGapIntelligence;

LOAD DATA LOCAL INFILE 'C:/Users/ELCOT/Downloads/Student_Data.csv'
INTO TABLE Student_Data
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    Year,
    Current_Course,
    Technical_Skills,
    Programming_Languages,
    Technical_Skill_Rating,
    Soft_Skills,
    Soft_Skill_Rating,
    Projects,
    Job_Role_Aspiration,
    Challenges_Faced,
    Career_Support_Needed,
    Preferred_Learning_Method
);
SELECT COUNT(*) AS Total_Students FROM Student_Data;
SELECT *FROM Student_Data LIMIT 10;
SELECT Year, COUNT(*) AS Student_Count FROM Student_Data GROUP BY Year;
SELECT * FROM Student_Data WHERE Year = 'Final Year';
SELECT Current_Course, COUNT(*) AS Total_Students FROM Student_Data GROUP BY Current_Course ORDER BY Total_Students DESC;
SELECT Job_Role_Aspiration, COUNT(*) AS Total_Students FROM Student_Data GROUP BY Job_Role_Aspiration ORDER BY Total_Students DESC;
SELECT Preferred_Learning_Method, COUNT(*) AS Total_Students FROM Student_Data GROUP BY Preferred_Learning_Method ORDER BY Total_Students DESC;
SELECT Projects,COUNT(*) AS Total_Students FROM Student_Data GROUP BY Projects;
SELECT AVG(Technical_Skill_Rating) AS Average_Technical_Rating FROM Student_Data;
SELECT AVG(Soft_Skill_Rating) AS Average_Soft_Skill_Rating FROM Student_Data;
SELECT AVG(Technical_Skill_Rating) AS Avg_Technical_Rating,AVG(Soft_Skill_Rating) AS Avg_Soft_Skill_Rating FROM Student_Data;
SELECT TRIM(challenge) AS Challenge,COUNT(*) AS Total_Students FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Challenges_Faced, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        challenge VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY TRIM(challenge)ORDER BY Total_Students DESC;
SELECT TRIM(support) AS Career_Support,COUNT(*) AS Total_Students FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Career_Support_Needed, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        support VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY TRIM(support)ORDER BY Total_Students DESC;
SELECT TRIM(skill) AS Technical_Skill, COUNT(*) AS Total_Students FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Technical_Skills, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        skill VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY TRIM(skill)ORDER BY Total_Students DESC;
SELECT TRIM(language) AS Programming_Language,COUNT(*) AS Total_Students FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Programming_Languages, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        language VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY TRIM(language)ORDER BY Total_Students DESC;
SELECT TRIM(skill) AS Soft_Skill, COUNT(*) AS Total_Students FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Soft_Skills, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        skill VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY TRIM(skill)ORDER BY Total_Students DESC;
SELECT
    Year,
    ROUND(AVG(Technical_Skill_Rating), 2) AS Avg_Technical_Rating,
    ROUND(AVG(Soft_Skill_Rating), 2) AS Avg_Soft_Skill_Rating
FROM Student_Data GROUP BY Year ORDER BY Year;
SELECT Job_Role_Aspiration,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Technical_Skill_Rating), 2) AS Avg_Technical_Rating
FROM Student_Data GROUP BY Job_Role_Aspiration ORDER BY Avg_Technical_Rating DESC;
SELECT Job_Role_Aspiration,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Soft_Skill_Rating), 2) AS Avg_Soft_Skill_Rating
FROM Student_Data GROUP BY Job_Role_Aspiration ORDER BY Avg_Soft_Skill_Rating DESC;
SELECT Projects,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Technical_Skill_Rating), 2) AS Avg_Technical_Rating
FROM Student_Data GROUP BY Projects ORDER BY Avg_Technical_Rating DESC;
SELECT Projects,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Soft_Skill_Rating), 2) AS Avg_Soft_Skill_Rating
FROM Student_Data GROUP BY Projects ORDER BY Avg_Soft_Skill_Rating DESC;
SELECT
    CASE
        WHEN Technical_Skill_Rating >= 4 THEN 'High'
        WHEN Technical_Skill_Rating = 3 THEN 'Medium'
        ELSE 'Low'
    END AS Skill_Category,
    COUNT(*) AS Total_Students
FROM Student_Data GROUP BY Skill_Category ORDER BY Total_Students DESC;
SELECT
    CASE
        WHEN Soft_Skill_Rating >= 4 THEN 'High'
        WHEN Soft_Skill_Rating = 3 THEN 'Medium'
        ELSE 'Low'
    END AS Soft_Skill_Category,
    COUNT(*) AS Total_Students
FROM Student_Data GROUP BY Soft_Skill_Category ORDER BY Total_Students DESC;
SELECT
    Job_Role_Aspiration,
    Challenges_Faced,
    COUNT(*) AS Total_Students
FROM Student_Data
GROUP BY Job_Role_Aspiration, Challenges_Faced
ORDER BY Job_Role_Aspiration, Total_Students DESC;
SELECT
    Job_Role_Aspiration,
    TRIM(support) AS Career_Support,
    COUNT(*) AS Total_Students
FROM Student_Data
CROSS JOIN JSON_TABLE(
    CONCAT('["', REPLACE(Career_Support_Needed, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        support VARCHAR(150) PATH '$'
    )
) AS jt
GROUP BY Job_Role_Aspiration, TRIM(support)
ORDER BY Job_Role_Aspiration, Total_Students DESC;
SELECT
    Current_Course,
    COUNT(*) AS Total_Students,
    ROUND(AVG(Technical_Skill_Rating), 2) AS Avg_Technical_Rating,
    ROUND(AVG(Soft_Skill_Rating), 2) AS Avg_Soft_Skill_Rating
FROM Student_Data
GROUP BY Current_Course
ORDER BY Avg_Technical_Rating DESC;
SELECT
    Year,
    Projects,
    COUNT(*) AS Total_Students
FROM Student_Data GROUP BY Year, Projects ORDER BY Year, Projects;
SELECT
    Job_Role_Aspiration,
    Preferred_Learning_Method,
    COUNT(*) AS Total_Students
FROM Student_Data
GROUP BY Job_Role_Aspiration, Preferred_Learning_Method
ORDER BY Job_Role_Aspiration, Total_Students DESC;













