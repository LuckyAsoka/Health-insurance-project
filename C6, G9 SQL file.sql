USE Lucky_Asoka_Project_insurance

-- To select all columns from the insurance table.
SELECT age, bmi, smoker_yes, charges
FROM cleaned_data

-- To count the total number of patients in the insurance dataset.
SELECT COUNT(*) AS Total_Patients
FROM cleaned_data


-- To calculate the average charges for all patients in the insurance dataset.
SELECT ROUND(AVG(charges), 2) AS Average_Charges
FROM cleaned_data


-- Calculate average insurance charge for smokers vs non-smokers?
SELECT smoker_yes, ROUND(AVG(charges), 2) AS Average_charges
FROM cleaned_data
GROUP BY smoker_yes


-- Which age groups have the highest average insurance cost?
SELECT
	CASE
		WHEN age < 18 THEN 'Child (0-17)'
		WHEN age BETWEEN 18 AND 30 THEN 'Young Adults (18-30)'
		WHEN age BETWEEN 31 AND 45 THEN 'Middle-age Adults (31-45)'
		WHEN age BETWEEN 46 AND 64 THEN 'Older Adults (46-64)'
			ELSE 'Senior (65 & Above)'
	END AS Age_groups,
	ROUND(AVG(charges), 2) AS Average_Charges
FROM 
	cleaned_data
GROUP BY 
    CASE 
        		WHEN age < 18 THEN 'Child (0-17)'
		WHEN age BETWEEN 18 AND 30 THEN 'Young Adults (18-30)'
		WHEN age BETWEEN 31 AND 45 THEN 'Middle-age Adults (31-45)'
		WHEN age BETWEEN 46 AND 64 THEN 'Older Adults (46-64)'
			ELSE 'Senior (65 & Above)'
    END
ORDER BY 
    Average_Charges DESC


	-- How does BMI category affect average charges?
SELECT
	CASE
		WHEN bmi < 18.5 THEN 'Underweight'
		WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal weight'
		WHEN bmi BETWEEN 25.0 AND 29.9 THEN 'Overweight'
		WHEN bmi BETWEEN 30.0 AND 34.9 THEN 'Obesity Class1'
		WHEN bmi BETWEEN 35.0 AND 39.9 THEN 'Obesity Class2'
		ELSE 'Extreme Obesity'
	END AS BMI_Category,
    COUNT (*) AS Patients_Count,    
	ROUND(AVG(charges), 2) AS Average_Charges
FROM 
	cleaned_data
GROUP BY 
    CASE 
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal weight'
        WHEN bmi BETWEEN 25.0 AND 29.9 THEN 'Overweight'
        WHEN bmi BETWEEN 30.0 AND 34.9 THEN 'Obesity Class1'
        WHEN bmi BETWEEN 35.0 AND 39.9 THEN 'Obesity Class2'
        ELSE 'Extreme Obesity'
    END
ORDER BY 
    Average_Charges DESC