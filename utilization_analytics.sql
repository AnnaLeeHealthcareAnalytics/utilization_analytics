-- Query #1: Monthly Admissions Using a CTE 
-- Business Question: How many patients were admitted each month, and how did admission volume change over time?

-- Without a CTE --
SELECT 
TO_CHAR(admit_date, 'YYYY-MM') AS month, 
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
ORDER BY month;

-- With a CTE --
WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT *
FROM monthly_admissions
ORDER BY month;



-- Query #2: Rank Departments by Average LOS Using RANK() OVER()
-- Business Question: Which departments have the longest average Length of Stay (LOS), and how do they compare to one another?

SELECT 
d.department_name,
ROUND(AVG(a.discharge_date - a.admit_date), 2) AS avg_los,
RANK() OVER(ORDER BY AVG(a.discharge_date - a.admit_date) DESC) AS ranking
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY ranking;



-- Query #3: Rank Departments by Patient Volume Using RANK() OVER()
-- Business Question: Which departments have the highest patient volume?

SELECT 
d.department_name,
COUNT(*) AS patient_volume,
RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY ranking;



-- Query #4: Rank Departments by Patient Volume Using ROW_NUMBER() OVER()
-- Business Question: Which departments rank from highest to lowest patient volume when every department must receive a unique ranking?

SELECT
d.department_name,
COUNT(*) AS patient_volume,
ROW_NUMBER() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY ranking;



-- Query #5: Rank Departments by Patient Volume Using DENSE_RANK() OVER()
-- Business Question: Which departments have the highest patient volume, and 
-- how should departments with the same patient volume be ranked without skipping rank numbers?

SELECT
d.department_name,
COUNT(*) AS patient_volume,
DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY ranking;



-- Query #6: Rank Departments by Average LOS Using DENSE_RANK() OVER()
-- Business Question: Which departments have the longest avg. Length of Stay (LOS), 
-- and how should departments with equal LOS be ranked without skipping rank numbers?

SELECT 
d.department_name,
ROUND(AVG(a.discharge_date - a.admit_date),2) AS avg_los,
DENSE_RANK() OVER (ORDER BY AVG(a.discharge_date - a.admit_date) DESC) AS ranking
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
ORDER BY ranking;



-- Query #7: Rank Months by Admission Volume Using RANK() OVER()
-- Business Question: Which months had the highest patient admission volume, and how do the months rank from busiest to least busy?

SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS patient_volume,
RANK() OVER(ORDER BY COUNT(*) DESC) AS ranking
FROM admissions 
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
ORDER BY ranking;



-- Query #8 Previous Month Admissions Using LAG() OVER()
-- Business Question: How does each month's admission volume compare to the previous month, and are patient admissions increasing or decreasing over time?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS admission_volume
FROM admissions
GROUP BY TO_CHAR(admit_date,'YYYY-MM')
)
SELECT 
month,
admission_volume,
LAG(admission_volume) OVER(ORDER BY month) AS previous_month_admissions_volume
FROM monthly_admissions
ORDER BY month;



-- Query #9: Following Month Admissions Using LEAD() OVER()
-- Business Question: How does each month's admission volume compare to the following month, and what future volume trend can be observed?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS admission_volume
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT
month,
admission_volume,
LEAD(admission_volume) OVER(ORDER BY month) AS following_month_admission_volume
FROM monthly_admissions
ORDER BY month;



-- Query #10: Month-over-Month Admission Change Using LAG() OVER()
-- Business Question: How many admissions did the hospital gain or lose compared to the previous month?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT
month,
total_admissions,
LAG(total_admissions) OVER(ORDER BY month) AS previous_month_total_admissions,
(total_admissions - LAG(total_admissions) OVER(ORDER BY month)) AS admission_change
FROM monthly_admissions
ORDER BY month;



-- Query #11: Percentage Change Using LAG() OVER()
-- Business Question: What is the percentage increase or decrease in admissions compared to the previous month?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT
month,
total_admissions,
LAG(total_admissions) OVER(ORDER BY month) AS previous_month_total_admissions,
ROUND(((total_admissions - LAG(total_admissions) OVER(ORDER BY month)) * 100.0 / 
       LAG(total_admissions) OVER(ORDER BY month)), 2) AS percentage_change
FROM monthly_admissions
ORDER BY month;



-- Query #12: Compare each department against the overall hospital average Using AVG() OVER()
-- Business Question: How does each department's average Length of Stay (LOS) compare to the hospital-wide average LOS?

WITH department_avg_los AS (
SELECT
d.department_name,
ROUND(AVG(a.discharge_date - a.admit_date),2) AS dept_avg_los
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
dept_avg_los,
ROUND(AVG(dept_avg_los) OVER(),2) AS hospital_avg_los
FROM department_avg_los
ORDER BY dept_avg_los DESC;



-- Query #13: Compare each department to the highest LOS department Using MAX() OVER()
-- Business Question: How does each department's average Length of Stay (LOS) compare to the department with the highest average LOS?

WITH department_avg_los AS (
SELECT 
d.department_name,
ROUND(AVG(a.discharge_date - a.admit_date),2) AS dept_avg_los
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
dept_avg_los,
MAX(dept_avg_los) OVER() AS highest_avg_los
FROM department_avg_los
ORDER BY dept_avg_los DESC;



-- Query #14: Compare each department against the lowest average LOS Using MIN() OVER()
-- Business Question: How does each department's average Length of Stay (LOS) compare to the department with the lowest average LOS?

WITH department_avg_los AS (
SELECT
d.department_name,
ROUND(AVG(a.discharge_date - a.admit_date),2) AS dept_avg_los
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
dept_avg_los,
MIN(dept_avg_los) OVER() AS lowest_avg_los
FROM department_avg_los
ORDER BY dept_avg_los DESC;



-- Query #15: Running Total Admissions Across Month Using SUM() OVER()
-- Business Question: How have patient admissions accumulated over time throughout the reporting period?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT 
month,
total_admissions,
SUM(total_admissions) OVER(ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_admissions
FROM monthly_admissions
ORDER BY month ASC;



-- Query #16: Running total across departments ranked by volume Using RANK() OVER()
-- Business Question: How many admissions has each dept handled, and what is the cumulative 
-- patient volume as depts are ranked from highest volume to lowest volume?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
RANK() OVER(ORDER BY total_admissions DESC) AS ranking,
SUM(total_admissions) OVER(ORDER BY total_admissions DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW ) AS running_total_admissions
FROM department_admissions
ORDER BY ranking;



-- Query #17: Compare Department Admissions to Hospital Average Admissions Using AVG() OVER()
-- Business Question: Which departments have admission volumes above or below the average department admission volume across the hospital?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
ROUND(AVG(total_admissions) OVER(),2) AS hospital_avg_admissions,
CASE
WHEN total_admissions > AVG(total_admissions) OVER() THEN 'Above Average'
WHEN total_admissions < AVG(total_admissions) OVER() THEN 'Below Average'
ELSE 'At Average'
END AS admission_volume_status
FROM department_admissions
ORDER BY department_name;



-- Query #18: Compare Department Admissions to Highest Department Admissions Using MAX() OVER()
-- Business Question: How does each department's admission volume compare to the busiest department in the hospital?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
MAX(total_admissions) OVER() AS highest_total_admissions
FROM department_admissions
ORDER BY department_name;



-- Query #19: Compare Department Admissions to Lowest Department Admissions Using MIN() OVER()
-- Business Question: How does each department's admission volume compare to the department with the lowest admission volume in the hospital?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
MIN(total_admissions) OVER() AS lowest_total_admissions
FROM department_admissions
ORDER BY department_name;



-- Query #20: Percentage of Total Admissions by Department Using SUM() OVER()
-- Business Question: What percentage of the hospital's total admissions is contributed by each department?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
ROUND((total_admissions * 100.0 / SUM(total_admissions) OVER()),2) AS percentage_contribution
FROM department_admissions
ORDER BY department_name;



-- Query #21: Running Total Admissions by Department Rank Using SUM() OVER()
-- Business Question: What percentage of total admissions is captured as departments are cumulatively added from highest volume to lowest volume?

WITH department_admissions AS (
SELECT 
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
RANK() OVER(ORDER BY total_admissions DESC) AS ranking,
SUM(total_admissions) OVER() AS hospital_total_admissions,
SUM(total_admissions) OVER(ORDER BY total_admissions DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_total_admissions,
ROUND((SUM(total_admissions) OVER(ORDER BY total_admissions DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) * 100.0 / SUM(total_admissions) OVER()),2) AS cumulative_percentage
FROM department_admissions
ORDER BY ranking;



-- Query #22: Department Share of Admissions Ranked Highest to Lowest Using RANK() OVER()
-- Business Question: Which departments contribute the largest share of hospital admissions?

WITH department_admissions AS (
SELECT
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
RANK() OVER(ORDER BY total_admissions DESC) AS ranking,
SUM(total_admissions) OVER() AS hospital_total_admissions,
ROUND((total_admissions * 100.0 / SUM(total_admissions) OVER()),2) AS percentage_contribution
FROM department_admissions
ORDER BY ranking;



-- Query #23: Department Admissions Compared to Hospital Total Using SUM() OVER()
-- Business Question: How many admissions does each department contribute relative to total hospital admissions?
-- Enhances Query #20 with raw totals and percentages together.

WITH department_admissions AS (
SELECT 
d.department_name,
COUNT(*) AS total_admissions
FROM admissions a
JOIN departments d
ON a.department_id = d.department_id
GROUP BY d.department_name
)
SELECT
department_name,
total_admissions,
SUM(total_admissions) OVER() AS hospital_total_admissions,
ROUND((total_admissions * 100 / SUM(total_admissions) OVER()),2 ) AS percentage_contribution
FROM department_admissions
ORDER BY department_name;



-- Query #24: Monthly Admissions Compared to Overall Monthly Average Using AVG() OVER()
-- Business Question: Which months had above-average or below-average admission volume?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT
month,
total_admissions,
ROUND(AVG(total_admissions) OVER(),2) AS hospital_monthly_avg,
CASE
WHEN total_admissions > AVG(total_admissions) OVER() THEN 'Above Average'
WHEN total_admissions < AVG(total_admissions) OVER() THEN 'Below Average'
ELSE 'At Average'
END AS admissions_status
FROM monthly_admissions
ORDER BY month;



-- Query #25: Highest and Lowest Admission Months Using MAX() OVER() and MIN() OVER()
-- Business Question: Which months experienced the highest and lowest patient volume?

WITH monthly_admissions AS (
SELECT
TO_CHAR(admit_date, 'YYYY-MM') AS month,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY TO_CHAR(admit_date, 'YYYY-MM')
)
SELECT
month,
total_admissions,
MIN(total_admissions) OVER() AS lowest_admissions,
MAX(total_admissions) OVER() AS highest_admissions,
CASE
WHEN total_admissions = MAX(total_admissions) OVER() THEN 'Highest'
WHEN total_admissions = MIN(total_admissions) OVER() THEN 'Lowest'
ELSE 'Normal'
END AS patient_volume_status
FROM monthly_admissions
ORDER BY month;




