-- Show all data
SELECT * FROM mydata;

-- Total rows
SELECT COUNT(*) FROM mydata;

-- Total population
SELECT SUM(population) FROM mydata;

-- Top 5 countries
SELECT country, population 
FROM mydata 
ORDER BY population DESC 
LIMIT 5;

-- Average population
SELECT AVG(population) FROM mydata;

-- Above average countries
SELECT country, population
FROM mydata
WHERE population > (
    SELECT AVG(population) FROM mydata
);