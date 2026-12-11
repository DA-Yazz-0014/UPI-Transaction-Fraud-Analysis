SELECT COUNT(*) AS Total_Transactions FROM upi_transaction_history;
SELECT ROUND(SUM(amount),2) AS Total_Transaction_Value
FROM upi_transaction_history;
SELECT ROUND(AVG(amount),2) AS Average_Transaction_Amount
FROM upi_transaction_history;
SELECT status,
       COUNT(*) AS Transaction_Count,
       ROUND(COUNT(*)*100.0/
            (SELECT COUNT(*) FROM upi_transaction_history),2) AS Percentage
FROM upi_transaction_history
GROUP BY status;
SELECT DATE_FORMAT(timestamp,'%Y-%m') AS Month,
       COUNT(*) AS Total_Transactions
FROM upi_transaction_history
GROUP BY Month
ORDER BY Month;
SELECT COUNT(*) AS Fraud_Transactions
FROM upi_transaction_history
WHERE fraud_flag='TRUE';
SELECT ROUND(COUNT(CASE WHEN fraud_flag='TRUE' THEN 1 END)*100.0/
       COUNT(*),2) AS Fraud_Rate
FROM upi_transaction_history;
SELECT device_type,
       COUNT(*) AS Fraud_Count
FROM upi_transaction_history
WHERE fraud_flag='TRUE'
GROUP BY device_type
ORDER BY Fraud_Count DESC;
SELECT channel,
       COUNT(*) AS Fraud_Count
FROM upi_transaction_history
WHERE fraud_flag='TRUE'
GROUP BY channel
ORDER BY Fraud_Count DESC;
SELECT m.merchant_type, COUNT(*) AS Fraud_Count
FROM upi_transaction_history t
JOIN merchant_info m
ON t.merchant_id = m.merchant_id
WHERE t.fraud_flag = 'TRUE'
GROUP BY m.merchant_type
ORDER BY Fraud_Count DESC;
SELECT COUNT(*) AS Failed_Transactions
FROM upi_transaction_history
WHERE status='FAILED';
SELECT ROUND(COUNT(CASE WHEN status='FAILED' THEN 1 END)*100.0/
       COUNT(*),2) AS Failure_Rate
FROM upi_transaction_history;
SELECT failure_reason, COUNT(*) AS Failure_Count
FROM upi_transaction_history
WHERE status='FAILED'
GROUP BY failure_reason
ORDER BY Failure_Count DESC;
SELECT channel,
       COUNT(*) AS Failed_Count
FROM upi_transaction_history
WHERE status='FAILED'
GROUP BY channel
ORDER BY Failed_Count DESC;
SELECT device_type,
       COUNT(*) AS Failed_Count
FROM upi_transaction_history
WHERE status='FAILED'
GROUP BY device_type
ORDER BY Failed_Count DESC;
SELECT COUNT(DISTINCT customer_id) AS Active_Customers
FROM upi_transaction_history;
SELECT customer_id,
       COUNT(*) AS Total_Transactions
FROM upi_transaction_history
GROUP BY customer_id
ORDER BY Total_Transactions DESC
LIMIT 10;
SELECT customer_id,
       ROUND(SUM(amount),2) AS Total_Value
FROM upi_transaction_history
GROUP BY customer_id
ORDER BY Total_Value DESC
LIMIT 10;
SELECT is_business_user,
       COUNT(*) AS Transactions,
       ROUND(SUM(amount),2) AS Total_Value
FROM upi_transaction_history t
JOIN customer_master c
ON t.customer_id=c.customer_id
GROUP BY is_business_user;
SELECT COUNT(DISTINCT merchant_id)
AS Active_Merchants
FROM upi_transaction_history;
SELECT merchant_id,
       COUNT(*) AS Transaction_Count
FROM upi_transaction_history
GROUP BY merchant_id
ORDER BY Transaction_Count DESC
LIMIT 10;
SELECT merchant_id,
       ROUND(SUM(amount),2) AS Transaction_Value
FROM upi_transaction_history
GROUP BY merchant_id
ORDER BY Transaction_Value DESC
LIMIT 10;
SELECT ROUND(AVG(satisfaction_score),2)
AS Average_Satisfaction
FROM customer_feedback_surveys;
DESCRIBE customer_feedback_surveys;
SELECT COUNT(*) FROM customer_feedback_surveys;
SELECT issue_resolved,
       satisfaction_score
FROM customer_feedback_surveys
LIMIT 10;
SELECT resolved,
       ROUND(AVG(satisfaction_score),2) AS Avg_Satisfaction
FROM customer_feedback_surveys
GROUP BY resolved;
SELECT issue_type,
       COUNT(*) AS Complaint_Count
FROM customer_feedback_surveys
GROUP BY issue_type
ORDER BY Complaint_Count DESC;
SELECT d.is_rooted, COUNT(CASE WHEN t.fraud_flag='TRUE' THEN 1 END)
       AS Fraud_Count
FROM upi_transaction_history t
JOIN device_info d
ON t.device_id=d.device_id
GROUP BY d.is_rooted;
SELECT
CASE
WHEN risk_score<3 THEN 'Low Risk'
WHEN risk_score<7 THEN 'Medium Risk'
ELSE 'High Risk'
END AS Risk_Group,
COUNT(CASE WHEN fraud_flag='TRUE' THEN 1 END)
AS Fraud_Count
FROM upi_transaction_history t
JOIN customer_master c
ON t.customer_id=c.customer_id
GROUP BY Risk_Group;
SELECT m.merchant_type,
       COUNT(CASE WHEN t.fraud_flag='TRUE' THEN 1 END) AS Fraud_Count
FROM upi_transaction_history t
JOIN merchant_info m
ON t.merchant_id = m.merchant_id
GROUP BY m.merchant_type
ORDER BY Fraud_Count DESC;
SELECT channel,
       COUNT(CASE WHEN status='FAILED' THEN 1 END)
AS Failed_Count
FROM upi_transaction_history
GROUP BY channel;
SELECT resolved,
       ROUND(AVG(satisfaction_score),2) AS Average_Score
FROM customer_feedback_surveys
GROUP BY resolved;
