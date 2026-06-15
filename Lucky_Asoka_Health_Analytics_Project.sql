-- CREATE DATABASE Lucky_Asoka_Health_Analytics
USE Lucky_Asoka_Health_Analytics_Project
SELECT TOP (1000) [age]
      ,[sex]
      ,[bmi]
      ,[children]
      ,[smoker]
      ,[region]
      ,[charges]
  FROM insurance

-- Number of rows in the insurance table
SELECT COUNT(*) AS Row_count
FROM insurance

-- Calculate the average insurance charge for age categories
SELECT 
    CASE 
        WHEN age <= 18 THEN 'Children'
        WHEN BMI < 26 THEN 'Young Adult'
        WHEN BMI < 64 THEN 'Overweight'
        ELSE 'Seniors'
    END AS Age_Category,
    AVG(Charges) AS Avg_Charge,
    COUNT(*) AS Count
FROM insurance
GROUP BY 
    CASE 
        WHEN age <= 18 THEN 'Children'
        WHEN BMI < 26 THEN 'Young Adult'
        WHEN BMI < 64 THEN 'Overweight'
        ELSE 'Seniors'
    END
ORDER BY MIN(Age)


-- Identify the individual with the lowest insurance charge
SELECT *
    FROM insurance
    WHERE Charges = (SELECT MIN(Charges) FROM insurance)

-- Identify the individual with the highest insurance charge
SELECT *
    FROM insurance
    WHERE Charges = (SELECT MAX(Charges) FROM insurance)

SELECT 
	Smoker, 
	AVG(Charges) AS Average_Charge_by_Smoker_Status
    FROM insurance
    GROUP BY Smoker


-- BMI impact on charges
SELECT 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight'
        WHEN BMI < 25 THEN 'Normal'
        WHEN BMI < 30 THEN 'Overweight'
        ELSE 'Obese'
    END AS BMI_Category,
    AVG(Charges) AS Avg_Charge,
    COUNT(*) AS Count
FROM insurance
GROUP BY 
    CASE 
        WHEN BMI < 18.5 THEN 'Underweight'
        WHEN BMI < 25 THEN 'Normal'
        WHEN BMI < 30 THEN 'Overweight'
        ELSE 'Obese'
    END
ORDER BY MIN(BMI)


-- Family size impact on charges
SELECT 
    Children,
    AVG(Charges) AS Avg_Charge,
    MIN(Charges) AS Min_Charge,
    MAX(Charges) AS Max_Charge,
    COUNT(*) AS Count
FROM insurance
GROUP BY Children
ORDER BY Children

-- Regional analysis of charges using median and mean
SELECT DISTINCT
    region,
    PERCENTILE_CONT(0.5) 
    WITHIN GROUP (ORDER BY Charges)
    OVER(PARTITION BY region) AS Region_Median_Charge
FROM insurance


SELECT region,
AVG(charges) as average_charge
FROM insurance
GROUP BY Region
ORDER BY average_charge