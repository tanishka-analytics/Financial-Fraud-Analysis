# Financial Transaction Intelligence: Fraud Detection & Risk Pattern Analysis

## 1. Project Overview
This project analyses financial transaction data using MySQL to identify fraud-labelled transactions and understand transaction patterns.

The objective is to explore transaction behaviour, calculate fraud percentages, and examine financial risk patterns using SQL queries.

## 2. Project Objectives
- Analyse normal and fraud-labelled transactions.
- Calculate the overall fraud percentage.
- Identify transaction types associated with fraud.
- Examine high-value fraud-labelled transactions.
- Analyse sender balance differences.
- Understand fraud patterns using SQL.

## 3. Dataset Information
- Dataset: Financial Fraud Transactions (Synthetic Dataset)
- Total Records: 10,000
- Total Columns: 10
- Fraud-labelled Transactions: 176
- Normal-labelled Transactions: 9,824

**Note:** This project uses synthetic data. The `isFraud` column contains pre-existing labels used for analysis. This project does not build or validate a live fraud detection model.

## 4. Tools & Technologies
- MySQL 8.0
- MySQL Workbench
- SQL

## 5. SQL Concepts Used
- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()
- ROUND()
- LIMIT
- JOINs (INNER JOIN, LEFT JOIN)
- Window Functions (ROW_NUMBER, RANK, SUM OVER, LAG)
- CTEs and Subqueries
- CASE Statements and Aggregations

## 6. Analysis Performed
The project includes 14 SQL queries covering:

1. Database and table selection.
2. Previewing transaction records.
3. Counting total transactions.
4. Analysing fraud and normal transactions.
5. Calculating overall fraud percentage.
6. Counting fraud-labelled transactions.
7. Counting normal-labelled transactions.
8. Analysing fraud by transaction type.
9. Identifying the top 10 fraud-labelled transactions by amount.
10. Calculating average fraud transaction amount.
11. Finding the highest and lowest fraud transaction amounts.
12. Analysing sender balance differences.
13. Calculating average fraud amount by transaction type.
14. Calculating fraud percentage by transaction type.
15. Fraud Analysis Using CTE
16. Ranking Fraud Transactions Using ROW_NUMBER()
17. Ranking Fraud Transactions Using RANK()
18. Cumulative Fraud Amount Using SUM() OVER()
19. Comparing Fraud Amounts Using LAG()
20. Fraud Analysis Using INNER JOIN
21. Fraud Analysis Using LEFT JOIN
22. Finding Above-Average Fraud Transactions Using Subquery
23. Categorizing Transactions Using CASE Statement

## 7. Key Findings
- The dataset contains 10,000 transactions.
- 176 transactions are labelled as fraudulent.
- 9,824 transactions are labelled as normal.
- The overall fraud-labelled transaction percentage is 1.76%.
- The highest fraud-labelled transaction amount identified was 130,972.51.
- The lowest fraud-labelled transaction amount identified was 207.97.

## 8. Conclusion
This project demonstrates how SQL can be used to analyse financial transaction data, identify patterns in pre-labelled fraud records, and generate meaningful insights.

It helped develop practical skills in data exploration, aggregation, filtering, grouping, sorting, and financial risk analysis.

## 9. Project Files
- `financial_fraud_transactions_synthetic.csv` – Dataset
- `financial_fraud_analysis.sql` – SQL queries
- `SS` – Screenshots of SQL queries and results

---
**Project Type:** SQL Data Analysis  
**Domain:** Financial Transactions & Fraud Analysis
