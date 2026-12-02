-- Financial Transaction Intelligence: Fraud Detection & Risk Pattern Analysis
-- Database: financial_fraud_analysis | Table: transactions
--
-- Dataset note: This is a synthetic dataset. isFraud contains supplied labels:
-- 1 = fraud-labelled, 0 = normal-labelled. These queries analyse the labels;
-- they do not independently detect or prove real-world fraud.

CREATE DATABASE IF NOT EXISTS financial_fraud_analysis;
USE financial_fraud_analysis;

-- 1. Preview 10 records
SELECT * FROM transactions LIMIT 10;

-- 2. Count all transactions
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- 3. Fraud-labelled vs normal-labelled transactions
SELECT isFraud, COUNT(*) AS total_transactions
FROM transactions
GROUP BY isFraud;

-- 4. Overall fraud-labelled transaction percentage
SELECT
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) AS fraud_percentage
FROM transactions;

-- 5. Count fraud-labelled transactions
SELECT COUNT(*) AS fraud_transactions
FROM transactions
WHERE isFraud = 1;

-- 6. Count normal-labelled transactions
SELECT COUNT(*) AS normal_transactions
FROM transactions
WHERE isFraud = 0;

-- 7. Fraud-labelled transactions by transaction type
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions
FROM transactions
GROUP BY type
ORDER BY fraud_transactions DESC;

-- 8. Top 10 highest-value fraud-labelled transactions
SELECT type, amount, nameOrig, nameDest
FROM transactions
WHERE isFraud = 1
ORDER BY amount DESC
LIMIT 10;

-- 9. Average fraud-labelled transaction amount
SELECT AVG(amount) AS average_fraud_amount
FROM transactions
WHERE isFraud = 1;

-- 10. Highest and lowest fraud-labelled transaction amounts
SELECT
    MAX(amount) AS highest_fraud_amount,
    MIN(amount) AS lowest_fraud_amount
FROM transactions
WHERE isFraud = 1;

-- 11. Sender balance difference for 10 fraud-labelled transactions
SELECT
    nameOrig,
    amount,
    oldbalanceOrg,
    newbalanceOrig,
    (oldbalanceOrg - newbalanceOrig) AS balance_difference
FROM transactions
WHERE isFraud = 1
LIMIT 10;

-- 12. Average fraud-labelled amount by transaction type
SELECT
    type,
    COUNT(*) AS total_fraud_transactions,
    AVG(amount) AS average_fraud_amount
FROM transactions
WHERE isFraud = 1
GROUP BY type
ORDER BY average_fraud_amount DESC;

-- 13. Total amount involved in fraud-labelled transactions
SELECT
    SUM(amount) AS total_fraud_amount,
    COUNT(*) AS total_fraud_transactions
FROM transactions
WHERE isFraud = 1;

-- 14. Fraud-labelled percentage within each transaction type
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 2) AS fraud_percentage
FROM transactions
GROUP BY type
ORDER BY fraud_percentage DESC;
