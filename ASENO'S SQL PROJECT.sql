/*
==========================================
Project: FIFA World Cup SQL Data Analysis
Author: Esethu Ntozakhe
Tool: MySQL Workbench
==========================================
*/

-- Use the database
USE fifa_worldcup;

-- 1. Display all records
SELECT *
FROM worldcups;

-- 2. Display the Year and Host Country
SELECT Year, `Host Country`
FROM worldcups;

-- 3. Display the Champion and Runners-up
SELECT Champion, `Runners-up`
FROM worldcups;

-- 4. Display the Host Country and Host Continent
SELECT `Host Country`, `Host Continent`
FROM worldcups;

-- 5. Show tournaments after the year 2000
SELECT *
FROM worldcups
WHERE Year > 2000;

-- 6. Count the total number of World Cup tournaments
SELECT COUNT(*) AS Total_Tournaments
FROM worldcups;

-- 7. Count how many times each country hosted the World Cup
SELECT `Host Country`, COUNT(*) AS Times_Hosted
FROM worldcups
GROUP BY `Host Country`
ORDER BY Times_Hosted DESC;

-- 8. Count how many tournaments each continent hosted
SELECT `Host Continent`, COUNT(*) AS Total_Hosted
FROM worldcups
GROUP BY `Host Continent`
ORDER BY Total_Hosted DESC;

-- 9. Display all tournaments hosted in Europe
SELECT *
FROM worldcups
WHERE `Host Continent` = 'Europe';

-- 10. Display all tournaments won by Brazil
SELECT *
FROM worldcups
WHERE Champion = 'Brazil';

-- 11. Display tournaments in chronological order
SELECT Year, `Host Country`, Champion
FROM worldcups
ORDER BY Year ASC;

