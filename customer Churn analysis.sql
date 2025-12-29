create database customer_churn;
use customer_churn;
CREATE TABLE customer_churn (
    CustomerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(30),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);
SELECT * FROM customer_churn LIMIT 10;
SELECT COUNT(*) AS total_customers FROM customer_churn;
SELECT 
  ROUND(COUNT(CASE WHEN churn='Yes' THEN 1 END)*100.0/COUNT(*),2) AS churn_rate
FROM customer_churn;
SELECT 
  ROUND(SUM(MonthlyCharges),2) AS revenue_lost
FROM customer_churn
WHERE churn='Yes';

SELECT Contract, COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn='Yes'
GROUP BY Contract;
SELECT PaymentMethod, COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn='Yes'
GROUP BY PaymentMethod;
SELECT 
  CASE 
    WHEN tenure < 12 THEN '0-12 Months'
    WHEN tenure BETWEEN 12 AND 24 THEN '12-24 Months'
    ELSE '24+ Months'
  END AS tenure_group,
  COUNT(*) AS churned_customers
FROM customer_churn
WHERE churn='Yes'
GROUP BY tenure_group;


