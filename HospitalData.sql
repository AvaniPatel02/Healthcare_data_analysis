CREATE DATABASE healthcare;
use healthcare;

ALTER TABLE hospital_admitions
RENAME TO hospital_admissions;

-- 1) What is the gender distribution of admitted patients?
SELECT Gender, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY Gender;

-- 2) Which age group has the highest hospital admissions?
SELECT
  CASE
    WHEN Age < 18 THEN 'Below 18'
    WHEN Age BETWEEN 18 AND 40 THEN '18–40'
    WHEN Age BETWEEN 41 AND 60 THEN '41–60'
    ELSE '60+'
  END AS age_group,
  COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY age_group
ORDER BY total_patients DESC;

-- 3️) What are the most common medical conditions? 
SELECT `Medical Condition`, COUNT(*) AS total_cases
FROM hospital_admissions
GROUP BY `Medical Condition`
ORDER BY total_cases DESC;

-- 4) Which doctors handle the highest patient load?
SELECT Doctor, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY Doctor
ORDER BY total_patients DESC;

-- 5) What is the distribution of admission types? 
SELECT `Admission Type`, COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY `Admission Type`
ORDER BY total_admissions DESC;


-- 6) Which hospitals receive the most admissions?
SELECT Hospital, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY Hospital
ORDER BY total_patients DESC;

 -- 7) Which insurance providers are most commonly used? 
SELECT `Insurance Provider`, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY `Insurance Provider`
ORDER BY total_patients DESC;

-- 8) What is the average billing amount per admission?
SELECT ROUND(AVG(`Billing Amount`), 2) AS avg_billing_amount
FROM hospital_admissions;
 
-- 9) Which medical conditions generate the highest average billing?
SELECT `Medical Condition`,
       ROUND(AVG(`Billing Amount`), 2) AS avg_bill
FROM hospital_admissions
GROUP BY `Medical Condition`
ORDER BY avg_bill DESC;

-- 10) What is the average length of hospital stay?
SELECT
  ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)), 2) AS avg_stay_days
FROM hospital_admissions;
 
-- 11) Which medical conditions lead to longer hospital stays?
SELECT `Medical Condition`,
       ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)), 2) AS avg_stay_days
FROM hospital_admissions
GROUP BY `Medical Condition`
ORDER BY avg_stay_days DESC;
 
-- 12) What is the relationship between admission type and billing amount?
SELECT `Admission Type`,
       ROUND(AVG(`Billing Amount`), 2) AS avg_bill
FROM hospital_admissions
GROUP BY `Admission Type`;
 
-- 13) Which doctors generate the highest total billing?
SELECT Doctor,
       ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM hospital_admissions
GROUP BY Doctor
ORDER BY total_billing DESC;

--  14) What percentage of patients have abnormal test results?
SELECT `Test Results`,
       COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hospital_admissions) AS percentage
FROM hospital_admissions
GROUP BY `Test Results`;
 
-- 15) Which medications are prescribed most frequently?
SELECT Medication, COUNT(*) AS prescription_count
FROM hospital_admissions
GROUP BY Medication
ORDER BY prescription_count DESC;
 
 -- 16) Which blood types are most common among patients?
SELECT `Blood Type`, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY `Blood Type`;

-- 17) Are senior citizens associated with higher billing?
SELECT
  CASE
    WHEN Age >= 60 THEN 'Senior (60+)'
    ELSE 'Non-Senior'
  END AS age_category,
  ROUND(AVG(`Billing Amount`), 2) AS avg_bill
FROM hospital_admissions
GROUP BY age_category;
 
-- 18) Which hospital has the highest average billing per patient?
SELECT Hospital,
       ROUND(AVG(`Billing Amount`), 2) AS avg_bill
FROM hospital_admissions
GROUP BY Hospital
ORDER BY avg_bill DESC;

-- 19) How does insurance impact billing amounts?
SELECT `Insurance Provider`,
       ROUND(AVG(`Billing Amount`), 2) AS avg_bill
FROM hospital_admissions
GROUP BY `Insurance Provider`;
 
 --  20) What is the key operational insight from the data?
SELECT Doctor, COUNT(*) AS total_patients
FROM hospital_admissions
GROUP BY Doctor
ORDER BY total_patients DESC;

-- 21) Which admission type has the longest average hospital stay?
SELECT `Admission Type`,
       ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)), 2) AS avg_stay_days
FROM hospital_admissions
GROUP BY `Admission Type`;
 
 -- 22) Which medical conditions are most common among senior citizens?
SELECT `Medical Condition`, COUNT(*) AS senior_cases
FROM hospital_admissions
WHERE Age >= 60
GROUP BY `Medical Condition`
ORDER BY senior_cases DESC;

--  23) Which doctors treat the highest number of senior patients?
SELECT Doctor, COUNT(*) AS senior_patients
FROM hospital_admissions
WHERE Age >= 60
GROUP BY Doctor
ORDER BY senior_patients DESC;

-- 24) Which hospital departments incur the highest billing amounts?
SELECT Hospital,
       ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM hospital_admissions
GROUP BY Hospital
ORDER BY total_billing DESC;
 
--  25) What is the relationship between test results and length of stay?
SELECT `Test Results`,
       ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)), 2) AS avg_stay_days
FROM hospital_admissions
GROUP BY `Test Results`;
