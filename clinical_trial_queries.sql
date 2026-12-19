-- Basic SQL on a SYNTHETIC clinical trial dataset (load trial_data_clean.csv into this table)
CREATE TABLE trial_data (
  patient_id VARCHAR(10), age INT, gender VARCHAR(10), site VARCHAR(20),
  treatment_arm VARCHAR(10), enrollment_date DATE, baseline_hba1c DECIMAL(3,1),
  week12_hba1c DECIMAL(3,1), adverse_event CHAR(1), ae_severity VARCHAR(10),
  visits_completed INT, dropout CHAR(1)
);

-- 1. Total patients
SELECT COUNT(*) AS total_patients
FROM trial_data;

-- 2. Patients per treatment arm
SELECT treatment_arm, COUNT(*) AS patients
FROM trial_data
GROUP BY treatment_arm;

-- 3. Dropout rate per site
SELECT site,
  COUNT(*) AS patients,
  SUM(CASE WHEN dropout = 'Y' THEN 1 ELSE 0 END) AS dropouts,
  ROUND(100.0 * SUM(CASE WHEN dropout = 'Y' THEN 1 ELSE 0 END) / COUNT(*), 1) AS dropout_pct
FROM trial_data
GROUP BY site
ORDER BY dropout_pct DESC;

-- 4. Adverse event patients per arm
SELECT treatment_arm, COUNT(*) AS ae_patients
FROM trial_data
WHERE adverse_event = 'Y'
GROUP BY treatment_arm;

-- 5. Average HbA1c reduction per arm
SELECT treatment_arm,
  ROUND(AVG(baseline_hba1c - week12_hba1c), 2) AS avg_reduction
FROM trial_data
WHERE week12_hba1c IS NOT NULL
GROUP BY treatment_arm;

-- 6. Patients by age group
SELECT CASE
    WHEN age <= 30 THEN '18-30'
    WHEN age <= 45 THEN '31-45'
    WHEN age <= 60 THEN '46-60'
    ELSE '61+' END AS age_group,
  COUNT(*) AS patients
FROM trial_data
WHERE age IS NOT NULL
GROUP BY age_group
ORDER BY age_group;
