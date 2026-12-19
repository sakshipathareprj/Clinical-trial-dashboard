# Clinical Trial Data Dashboard

An interactive dashboard and SQL analysis on a **synthetic** Phase II Type 2 diabetes trial dataset (Drug vs Placebo). No real patient data is used.

**Live dashboard:** https://sakshipathareprj.github.io/Clinical-trial-dashboard/

## What it shows
- Patients enrolled (250 patients, 6 sites)
- Dropout rate and adverse event (AE) rate
- Average HbA1c reduction (Baseline minus Week 12), Drug vs Placebo
- AEs by severity, enrollment by month, age groups and dropout by site
- Filters for site, gender and treatment arm

## Data cleaning
- Removed 3 duplicate rows
- Handled missing Gender and Age values
- Created age groups (18-30, 31-45, 46-60, 61+)

## Files
- `index.html`: the dashboard
- `trial_data_clean.csv`: cleaned dataset
- `clinical_trial_queries.sql`: 6 basic SQL queries (COUNT, GROUP BY, CASE, AVG)

## Key findings
- Drug arm: average HbA1c reduction of 1.06 vs 0.29 for Placebo
- Adverse event rate: about 30% for Drug vs 20% for Placebo
- Dropout was lower in the Drug arm than in the Placebo arm

## Tools
SQL, Excel, data cleaning, data visualization
