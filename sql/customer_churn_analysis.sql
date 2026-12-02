-- Create Customer Churn Table
CREATE TABLE customer_churn (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges NUMERIC(10,2),
    TotalCharges NUMERIC(10,2),
    Churn VARCHAR(5)
);


-- Check Total Records
SELECT COUNT(*) AS total_customers
FROM customer_churn;

-- Display First 10 Records
SELECT *
FROM customer_churn
LIMIT 10;

-- Check Churn Distribution
SELECT churn, COUNT(*) AS customer_count
FROM customer_churn
GROUP BY churn;

-- Overall Customer Churn Analysis
SELECT COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers, COUNT(CASE WHEN churn = 'No' THEN 1 END) AS retained_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn;

-- Analyze Churn by Customer Demographics
SELECT gender, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY gender
ORDER BY churn_rate_percentage DESC;

-- Analyze Churn by Senior Citizen Status
SELECT seniorcitizen, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY seniorcitizen
ORDER BY seniorcitizen;

-- Analyze Churn by Partner Status
SELECT partner, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY partner
ORDER BY churn_rate_percentage DESC;

-- Analyze Churn by Tenure Groups
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customer_churn

GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END

ORDER BY MIN(tenure);

-- Analyze Churn by Contract Type
SELECT contract, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

-- Analyze Churn by Internet Service
SELECT internetservice, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY internetservice
ORDER BY churn_rate_percentage DESC;

-- Analyze Churn by Payment Method
SELECT paymentmethod, COUNT(*) AS total_customers, COUNT(CASE WHEN churn = 'Yes' THEN 1 END) AS churned_customers,
    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY paymentmethod
ORDER BY churn_rate_percentage DESC;

-- Analyze Average Charges by Churn Status
SELECT churn, ROUND(AVG(monthlycharges), 2) AS average_monthly_charges, ROUND(AVG(totalcharges), 2) AS average_total_charges
FROM customer_churn
GROUP BY churn
ORDER BY churn;