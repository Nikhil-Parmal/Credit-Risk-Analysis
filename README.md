# Credit Risk Analysis | MySQL & Power BI

## Project Overview

This project focuses on analyzing borrower and loan data to identify credit risk patterns, understand loan default behavior, and generate actionable business insights using **MySQL and Power BI**.

The project involves data cleaning, data validation, duplicate detection, SQL-based exploratory analysis, and interactive dashboard development to evaluate loan default trends across different borrower and loan characteristics.

## Business Objectives

- Analyze loan default patterns across different loan grades.
- Identify borrower segments with higher default rates.
- Understand the relationship between income burden and loan defaults.
- Evaluate credit risk based on employment length and credit history.
- Generate data-driven insights to support better lending decisions.

## Tools & Technologies

- **MySQL 8.0:** Data cleaning, validation, SQL queries, and analysis.
- **Power BI Desktop:** Dashboard development and data visualization.
- **SQL:** Aggregations, CASE statements, subqueries, GROUP BY, and duplicate detection.

## Dataset Description

The dataset contains borrower information and loan-related attributes, including:

| Category | Key Attributes |
|---|---|
| Borrower Details | Age, Annual Income, Home Ownership |
| Employment | Employment Length |
| Loan Information | Loan Amount, Interest Rate, Loan Grade |
| Loan Purpose | Education, Medical, Personal, Venture, etc. |
| Credit History | Credit History Length, Previous Default Indicator |
| Target Variable | Loan Status |

## Project Workflow

### 1. Data Import & Preparation
- Created a MySQL database and imported the raw credit risk dataset.
- Created raw and staging tables for data preparation.
- Maintained a backup before performing deduplication.

### 2. Data Cleaning & Validation
- Identified missing and zero values in employment length and interest rates.
- Flagged invalid borrower ages above 100 and handled them as NULL.
- Performed duplicate detection across all dataset columns.
- Created a deduplicated staging table using DISTINCT.
- Validated missing values and data consistency after cleaning.

### 3. Exploratory Data Analysis (SQL)

Performed credit risk analysis across multiple dimensions:

- Loan Grade-wise Default Rate
- Loan Purpose-wise Default Rate
- Home Ownership-wise Default Rate
- Income Burden Group Analysis
- Employment Length-wise Default Rate
- Credit History Length Analysis
- Loan Amount and Defaulted Loan Amount Analysis

### 4. Power BI Dashboard

Developed an interactive dashboard to visualize loan performance and borrower risk patterns.

**Key Dashboard Metrics:**
- Total Loans
- Defaulted Loans
- Default Rate
- Loan Status Distribution
- Average Loan Amount

**Analysis & Visualizations:**
- Default Rate by Loan Grade
- Default Rate by Loan Purpose
- Default Rate by Home Ownership
- Default Rate by Income Burden
- Default Rate by Employment Group

**Planned Dashboard Filters:**
- Loan Grade
- Loan Intent
- Home Ownership
- Income Burden Group
- Employment Group

## SQL Concepts Applied

- Data Cleaning and Validation
- Aggregate Functions
- GROUP BY and ORDER BY
- CASE WHEN Statements
- Subqueries
- DISTINCT
- Duplicate Detection
- NULL Handling
- Conditional Aggregations

## Business Value

This analysis helps understand borrower risk segments and identify patterns associated with loan defaults. The insights can support lending teams in evaluating borrower profiles, monitoring portfolio risk, and improving data-driven credit assessment.

## Project Files

| File | Description |
|---|---|
| `Credit Risk Analysis use of MYSQL.sql` | SQL scripts for data preparation and analysis |
| `Credit Risk Analysis.pbix` | Interactive Power BI dashboard |

## Skills Demonstrated

**SQL | MySQL | Power BI | Data Cleaning | Exploratory Data Analysis | Data Validation | Data Visualization | Business Intelligence | Credit Risk Analysis**

---

*This project is developed for learning and portfolio demonstration purposes.*
