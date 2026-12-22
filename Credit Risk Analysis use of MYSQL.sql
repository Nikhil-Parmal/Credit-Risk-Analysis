CREATE DATABASE credit_risk_analysis;

USE credit_risk_analysis;

USE credit_risk_analysis;

CREATE TABLE credit_risk_raw (
    person_age INT,
    person_income BIGINT,
    person_home_ownership VARCHAR(20),
    person_emp_length DECIMAL(5,2),
    loan_intent VARCHAR(50),
    loan_grade VARCHAR(5),
    loan_amnt DECIMAL(12,2),
    loan_int_rate DECIMAL(6,3),
    loan_status TINYINT,
    loan_percent_income DECIMAL(6,4),
    cb_person_default_on_file CHAR(1),
    cb_person_cred_hist_length INT
);

LOAD DATA LOCAL INFILE "C:/Users/hp/Downloads/credit_risk_dataset.csv/credit_risk_dataset.csv"
INTO TABLE credit_risk_raw
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    person_age,
    person_income,
    person_home_ownership,
    person_emp_length,
    loan_intent,
    loan_grade,
    loan_amnt,
    loan_int_rate,
    loan_status,
    loan_percent_income,
    cb_person_default_on_file,
    cb_person_cred_hist_length
);

SELECT COUNT(*) AS total_records
FROM credit_risk_raw;

SELECT *
FROM credit_risk_raw
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    SUM(person_emp_length IS NULL) AS emp_length_nulls,
    SUM(person_emp_length = 0) AS emp_length_zeros,
    SUM(loan_int_rate IS NULL) AS interest_rate_nulls,
    SUM(loan_int_rate = 0) AS interest_rate_zeros
FROM credit_risk_raw;

SELECT
    loan_int_rate,
    COUNT(*) AS total_records
FROM credit_risk_raw
GROUP BY loan_int_rate
ORDER BY loan_int_rate;

SELECT
    SUM(loan_int_rate = 0) AS zero_interest_rate,
    SUM(person_emp_length = 0) AS zero_emp_length,
    SUM(loan_int_rate IS NULL) AS null_interest_rate,
    SUM(person_emp_length IS NULL) AS null_emp_length
FROM credit_risk_raw;

SELECT
    COUNT(*) AS total_records,
    SUM(person_emp_length = 0) AS zero_emp_length,
    SUM(
        person_emp_length = 0
        AND loan_intent = 'EDUCATION'
    ) AS education_loan_with_zero_emp
FROM credit_risk_raw;

SELECT *
FROM credit_risk_raw
WHERE loan_int_rate = 0
LIMIT 20;

SELECT *
FROM credit_risk_raw
WHERE person_emp_length = 0
LIMIT 20;
-- create a Copy file 
USE credit_risk_analysis;

CREATE TABLE credit_risk_staging
LIKE credit_risk_raw;
INSERT INTO credit_risk_staging
SELECT *
FROM credit_risk_raw;

SELECT COUNT(*) AS total_rows
FROM credit_risk_staging;

UPDATE credit_risk_staging
SET loan_int_rate = NULL
WHERE loan_int_rate = 0;

SHOW KEYS FROM credit_risk_staging;
DESCRIBE credit_risk_staging;

SELECT COUNT(*) AS zero_interest_records
FROM credit_risk_staging
WHERE loan_int_rate = 0;

UPDATE credit_risk_staging
SET loan_int_rate = NULL
WHERE loan_int_rate = 0;

SELECT COUNT(*) AS zero_interest_records
FROM credit_risk_staging
WHERE loan_int_rate = 0;

UPDATE credit_risk_staging
SET loan_int_rate = NULL
WHERE loan_int_rate = 0;

SET SQL_SAFE_UPDATES = 0;

UPDATE credit_risk_staging
SET loan_int_rate = NULL
WHERE loan_int_rate = 0;

SELECT
    COUNT(*) AS total_rows,
    SUM(loan_int_rate IS NULL) AS missing_interest_rates,
    SUM(loan_int_rate = 0) AS zero_interest_rates
FROM credit_risk_staging;

SELECT COUNT(*) AS zero_emp_length
FROM credit_risk_staging
WHERE person_emp_length = 0;

UPDATE credit_risk_staging
SET person_emp_length = NULL
WHERE person_emp_length = 0;

SELECT
    COUNT(*) AS total_rows,
    SUM(loan_int_rate IS NULL) AS missing_interest_rates,
    SUM(person_emp_length IS NULL) AS missing_emp_lengths,
    SUM(loan_int_rate = 0) AS zero_interest_rates,
    SUM(person_emp_length = 0) AS zero_emp_lengths
FROM credit_risk_staging;

SELECT
    MIN(person_age) AS min_age,
    MAX(person_age) AS max_age,
    MIN(person_income) AS min_income,
    MAX(person_income) AS max_income,
    MIN(loan_amnt) AS min_loan,
    MAX(loan_amnt) AS max_loan
FROM credit_risk_staging;

SELECT
    person_age,
    COUNT(*) AS total_records
FROM credit_risk_staging
WHERE person_age > 100
GROUP BY person_age
ORDER BY person_age;

SELECT *
FROM credit_risk_staging
WHERE person_age > 100;

UPDATE credit_risk_staging
SET person_age = NULL
WHERE person_age > 100;

SET SQL_SAFE_UPDATES = 0;


UPDATE credit_risk_staging
SET person_age = NULL
WHERE person_age > 100;


SELECT COUNT(*) AS suspicious_age_records
FROM credit_risk_staging
WHERE person_age > 100;

SELECT
    person_income,
    COUNT(*) AS total_records
FROM credit_risk_staging
WHERE person_income >= 1000000
GROUP BY person_income
ORDER BY person_income DESC;

SELECT
    person_age,
    person_income,
    person_home_ownership,
    loan_amnt,
    loan_int_rate,
    loan_percent_income,
    loan_status
FROM credit_risk_staging
WHERE person_income >= 1000000
ORDER BY person_income DESC;

SELECT
    COUNT(*) AS total_records,
    SUM(person_income IS NULL) AS missing_income,
    SUM(person_income <= 0) AS non_positive_income,
    MIN(person_income) AS minimum_income,
    MAX(person_income) AS maximum_income
FROM credit_risk_staging;

SELECT
    loan_status,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM credit_risk_staging),
        2
    ) AS percentage
FROM credit_risk_staging
GROUP BY loan_status
ORDER BY loan_status;

SELECT
    loan_grade,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(
        AVG(loan_status) * 100,
        2
    ) AS default_rate_pct
FROM credit_risk_staging
GROUP BY loan_grade
ORDER BY loan_grade;

SELECT
    loan_intent,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

SELECT
    loan_grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amnt), 2) AS avg_loan_amount,
    SUM(loan_amnt) AS total_loan_amount,
    SUM(CASE
        WHEN loan_status = 1 THEN loan_amnt
        ELSE 0
    END) AS defaulted_loan_amount,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY loan_grade
ORDER BY loan_grade;

SELECT
    CASE
        WHEN loan_percent_income <= 0.10 THEN '0-10%'
        WHEN loan_percent_income <= 0.20 THEN '10-20%'
        WHEN loan_percent_income <= 0.30 THEN '20-30%'
        ELSE 'Above 30%'
    END AS income_burden_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY income_burden_group
ORDER BY default_rate_pct DESC;

SELECT
    person_home_ownership,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY person_home_ownership
ORDER BY default_rate_pct DESC;

SELECT
    CASE
        WHEN person_emp_length IS NULL THEN 'Unknown'
        WHEN person_emp_length <= 2 THEN '0-2 years'
        WHEN person_emp_length <= 5 THEN '3-5 years'
        WHEN person_emp_length <= 10 THEN '6-10 years'
        ELSE 'Above 10 years'
    END AS employment_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY employment_group
ORDER BY default_rate_pct DESC;

SELECT
    CASE
        WHEN cb_person_cred_hist_length <= 2 THEN '0-2 years'
        WHEN cb_person_cred_hist_length <= 5 THEN '3-5 years'
        WHEN cb_person_cred_hist_length <= 10 THEN '6-10 years'
        ELSE 'Above 10 years'
    END AS credit_history_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM credit_risk_staging
GROUP BY credit_history_group
ORDER BY default_rate_pct DESC;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT person_age, person_income, person_home_ownership,
           person_emp_length, loan_intent, loan_grade, loan_amnt,
           loan_int_rate, loan_status, loan_percent_income,
           cb_person_default_on_file, cb_person_cred_hist_length)
        AS distinct_complete_records
FROM credit_risk_staging;

SELECT
    COUNT(*) AS duplicate_groups,
    SUM(record_count - 1) AS extra_duplicate_rows
FROM (
    SELECT COUNT(*) AS record_count
    FROM credit_risk_staging
    GROUP BY
        person_age,
        person_income,
        person_home_ownership,
        person_emp_length,
        loan_intent,
        loan_grade,
        loan_amnt,
        loan_int_rate,
        loan_status,
        loan_percent_income,
        cb_person_default_on_file,
        cb_person_cred_hist_length
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    person_age,
    person_income,
    person_home_ownership,
    person_emp_length,
    loan_intent,
    loan_grade,
    loan_amnt,
    loan_int_rate,
    loan_status,
    loan_percent_income,
    cb_person_default_on_file,
    cb_person_cred_hist_length,
    COUNT(*) AS duplicate_count
FROM credit_risk_staging
GROUP BY
    person_age,
    person_income,
    person_home_ownership,
    person_emp_length,
    loan_intent,
    loan_grade,
    loan_amnt,
    loan_int_rate,
    loan_status,
    loan_percent_income,
    cb_person_default_on_file,
    cb_person_cred_hist_length
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

SELECT
    duplicate_count,
    COUNT(*) AS number_of_groups
FROM (
    SELECT COUNT(*) AS duplicate_count
    FROM credit_risk_staging
    GROUP BY
        person_age,
        person_income,
        person_home_ownership,
        person_emp_length,
        loan_intent,
        loan_grade,
        loan_amnt,
        loan_int_rate,
        loan_status,
        loan_percent_income,
        cb_person_default_on_file,
        cb_person_cred_hist_length
) AS grouped_records
WHERE duplicate_count > 1
GROUP BY duplicate_count
ORDER BY duplicate_count;

SELECT
    COUNT(*) AS total_rows,
    SUM(person_age IS NULL) AS missing_age,
    SUM(person_income IS NULL) AS missing_income,
    SUM(loan_amnt IS NULL) AS missing_loan_amount,
    SUM(loan_status IS NULL) AS missing_loan_status
FROM credit_risk_staging;

SELECT
    loan_status,
    COUNT(*) AS record_count
FROM credit_risk_staging
WHERE person_age IS NULL
GROUP BY loan_status;

SELECT
    SUM(loan_int_rate IS NULL) AS missing_interest_rate,
    SUM(person_emp_length IS NULL) AS missing_employment_length,
    SUM(person_age IS NULL) AS missing_age
FROM credit_risk_staging;

SELECT
    COUNT(*) AS total_rows
FROM credit_risk_raw;

SELECT
    COUNT(*) AS duplicate_groups,
    SUM(record_count - 1) AS extra_duplicate_rows
FROM (
    SELECT COUNT(*) AS record_count
    FROM credit_risk_raw
    GROUP BY
        person_age,
        person_income,
        person_home_ownership,
        person_emp_length,
        loan_intent,
        loan_grade,
        loan_amnt,
        loan_int_rate,
        loan_status,
        loan_percent_income,
        cb_person_default_on_file,
        cb_person_cred_hist_length
    HAVING COUNT(*) > 1
) AS duplicates;

CREATE TABLE credit_risk_staging_backup AS
SELECT *
FROM credit_risk_staging;

SELECT
    (SELECT COUNT(*)
     FROM credit_risk_staging) AS staging_rows,
    (SELECT COUNT(*)
     FROM credit_risk_staging_backup) AS backup_rows;
     
     CREATE TABLE credit_risk_staging_dedup AS
SELECT DISTINCT *
FROM credit_risk_staging;

SELECT
    COUNT(*) AS total_rows
FROM credit_risk_staging_dedup;

SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        person_age,
        person_income,
        person_home_ownership,
        person_emp_length,
        loan_intent,
        loan_grade,
        loan_amnt,
        loan_int_rate,
        loan_status,
        loan_percent_income,
        cb_person_default_on_file,
        cb_person_cred_hist_length
    FROM credit_risk_staging_dedup
    GROUP BY
        person_age,
        person_income,
        person_home_ownership,
        person_emp_length,
        loan_intent,
        loan_grade,
        loan_amnt,
        loan_int_rate,
        loan_status,
        loan_percent_income,
        cb_person_default_on_file,
        cb_person_cred_hist_length
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    COUNT(*) AS total_rows,
    SUM(person_age IS NULL) AS missing_age,
    SUM(person_emp_length IS NULL) AS missing_emp_length,
    SUM(loan_int_rate IS NULL) AS missing_loan_int_rate
FROM credit_risk_staging_dedup;


SELECT
    SUM(person_emp_length = 0) AS zero_emp_length,
    SUM(loan_int_rate = 0) AS zero_interest_rate,
    SUM(person_age > 100) AS invalid_age
FROM credit_risk_staging_dedup;

RENAME TABLE
    credit_risk_staging TO credit_risk_staging_before_dedup,
    credit_risk_staging_dedup TO credit_risk_staging;
    
    SELECT
    COUNT(*) AS total_rows,
    SUM(person_age IS NULL) AS missing_age,
    SUM(person_emp_length IS NULL) AS missing_emp_length,
    SUM(loan_int_rate IS NULL) AS missing_loan_int_rate
FROM credit_risk_staging;

