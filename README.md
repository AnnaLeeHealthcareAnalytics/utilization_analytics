#   Healthcare Admissions & Utilization Analytics (SQL/PostgreSQL Project)
## Project Overview

This project complements my previous project, Healthcare Patient Flow & Length of Stay (LOS) Analytics, by focusing on hospital admissions, department utilization, and operational reporting rather than patient flow and length of stay analysis. Leveraged advanced SQL techniques including Common Table Expressions (CTEs) and Window Functions to measure departmental contribution to overall hospital activity and generate utilization insights to support operational reporting and resource planning.

The project examined hospital admissions from multiple analytical perspectives, including departmental ranking, percentage contribution, and cumulative utilization calculations. Advanced Window Functions were used to calculate running totals, cumulative percentages, and overall averages, providing a comprehensive view of how patient demand was distributed across the hospital.


## Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub


## Database

Database Name: Reused patient_flow_analytics from previous project. 
Reason: This project focuses on advanced SQL, window functions, and CTEs rather than database design.


Tables:

- patients
- departments
- admissions

Schema:

patients <-- admissions --> departments

Key Relationships:

- admissions.patient_id → patients.patient_id
- admissions.department_id → departments.department_id


## Healthcare Analytics Knowledge Demonstrated

- Hospital Admissions Analytics 
- Healthcare Utilization Measurement 
- Department Performance Analysis 
- Operational Reporting 


## Advanced SQL Skills Demonstrated

- Common Table Expressions (CTEs) 
- Window Functions 
- ROW_NUMBER()
- RANK() OVER()
- DENSE_RANK()
- SUM() OVER() 
- AVG() OVER() 
- MIN() OVER() 
- MAX() OVER() 
- LAG() OVER()
- LEAD() OVER()
- Running Totals 
- Cumulative Percentage Calculations 
- Conditional Logic (CASE WHEN) 


## Analytics Queries

The project includes 25 healthcare analytics queries covering:

- Admissions
  - Total admissions
  - Monthly admissions
  - Department admissions

- Utilization
  - Most-utilized departments
  - Least-utilized departments
  - Department contribution percentages

- Demand Patterns
  - High-volume months
  - Low-volume months
  - Above-average months
  - Volume trends

- Operational Reporting
  - Rankings
  - Running totals
  - Cumulative percentages
  - Comparative analysis


## SQL Script File

- utilization_analytics.sql


## Notes

This project uses entirely synthetic healthcare data created solely for demonstration and portfolio purposes. 
No real patient information, protected health information (PHI), or confidential healthcare data was used.
