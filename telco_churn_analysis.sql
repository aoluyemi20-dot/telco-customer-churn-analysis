-- Telco Customer Churn Analysis
-- Database: telco_churn

-- 1. Overall churn rate
SELECT
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE
  0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn ='Yes' THEN 1 
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS 
FROM telco_customer; 

-- 2. Churn by Contract type
SELECT CONTRACT,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE
  0 END) AS churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
Churn_rate_percent
FROM telco_customers
GROUP BY Contract
ORDER BY churn_rate_percent DESC;

-- 3. Churn by Tenure group
SELECT
CASE
WHEN tenure <= 12 Tenure '0-12 months'
WHEN tenure <= 24 THEN '13-24 months'
WHEN tenure <= 48 TEHN '25-48 months'
ELSE '49+ months'
END AS tenure_group,
COUNT(*) AS total_customers,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
Churn_rate_percent
FROM telco_customers
GROUP BY tenure_group
ORDER BY churn_rate_percent DESC;

--4. Churn by Tech Support and Online Security
SELECT TechSupport, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
Churn_rate_percent
FROM telco_customers
GROUP BY TechSupport;

SELECT OnlineSecurity, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
churn_rate_percent
FROM telco_customers
GROUP BY OnlineSecurity;

-- 5. Churn by Payment Method
SELECT PaymentMethod, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
Churn_rate_percent
FROM telco_customers
GROUP BY PaymentMethod
ORDER BY churn_rate_percent DESC;

-- 6. Churn by Internet Service
SELECT InternetService, COUNT(*) AS total,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1
  ELSE 0 END) * 100.0 / COUNT(*), 1) AS
churn_rate_percent
FROM telco_customers
GROUP BY InternetService
ORDER BY churn_rate_percent DESC;

-- 7. Average Monthly Charges: Churned vs
Stayed
SELECT Churn, ROUND(AVG(MonthlyCharges),
  2) AS avg_monthly_charges
FROM telco_customers
GROUP BY Churn;
