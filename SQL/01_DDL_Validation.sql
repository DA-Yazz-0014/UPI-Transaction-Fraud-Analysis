CREATE DATABASE upi_transaction_analysis;
USE upi_transaction_analysis;
CREATE TABLE Customer_Master (
    customer_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(50),
    mobile_number VARCHAR(15),
    age INT,
    gender VARCHAR(15),
    region VARCHAR(50),
    date_joined DATE,
    is_business_user BOOLEAN,
    risk_score DECIMAL(3,2)
);
show tables;
CREATE TABLE Merchant_Info (
    merchant_id VARCHAR(20) PRIMARY KEY,
    merchant_name VARCHAR(50),
    merchant_type VARCHAR(30),
    region VARCHAR(50),
    onboard_date DATE,
    risk_score DECIMAL(3,2)
);
CREATE TABLE Device_Info (
    device_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    device_type VARCHAR(20),
    app_version VARCHAR(20),
    is_rooted BOOLEAN,
    last_active DATETIME,
    FOREIGN KEY (customer_id)
        REFERENCES Customer_Master(customer_id)
);
CREATE TABLE UPI_Account_Details (
    upi_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    bank_name VARCHAR(50),
    account_type VARCHAR(20),
    date_added DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES Customer_Master(customer_id)
);
CREATE TABLE Customer_Feedback_Surveys (
    feedback_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    date_submitted DATE,
    feedback_text TEXT,
    satisfaction_score INT,
    issue_type VARCHAR(30),
    resolved BOOLEAN,
    FOREIGN KEY (customer_id)
        REFERENCES Customer_Master(customer_id)
);
CREATE TABLE UPI_Transaction_History (
    transaction_id VARCHAR(20) PRIMARY KEY,
    upi_id VARCHAR(20),
    customer_id VARCHAR(20),
    timestamp DATETIME,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(30),
    merchant_id VARCHAR(20),
    counterparty_upi VARCHAR(100),
    status VARCHAR(20),
    device_id VARCHAR(20),
    device_type VARCHAR(20),
    channel VARCHAR(30),
    fraud_flag BOOLEAN,
    reversal_flag BOOLEAN,
    failure_reason VARCHAR(100),

    FOREIGN KEY (upi_id)
        REFERENCES UPI_Account_Details(upi_id),
    FOREIGN KEY (customer_id)
        REFERENCES Customer_Master(customer_id),
    FOREIGN KEY (merchant_id)
        REFERENCES Merchant_Info(merchant_id),
    FOREIGN KEY (device_id)
        REFERENCES Device_Info(device_id)
);
CREATE TABLE Fraud_Alert_History (
    alert_id VARCHAR(20) PRIMARY KEY,
    transaction_id VARCHAR(20),
    alert_type VARCHAR(50),
    alert_date DATE,
    resolved BOOLEAN,
    resolution_date DATE,
    remarks TEXT,

    FOREIGN KEY (transaction_id)
        REFERENCES UPI_Transaction_History(transaction_id)
);
show tables;
ALTER TABLE customer_master
MODIFY COLUMN is_business_user VARCHAR(5);
describe customer_master;
SELECT COUNT(*) AS Total_Customers
FROM Customer_Master;
SELECT COUNT(*) AS merchant_count
FROM merchant_info;
ALTER TABLE device_info
MODIFY COLUMN is_rooted VARCHAR(5);
SELECT COUNT(*) AS upi_accounts
FROM upi_account_details;
ALTER TABLE customer_feedback_surveys
MODIFY COLUMN resolved VARCHAR(5);
SELECT COUNT(*) AS feedback_count
FROM customer_feedback_surveys;
ALTER TABLE upi_transaction_history
MODIFY COLUMN fraud_flag VARCHAR(5);
ALTER TABLE upi_transaction_history
MODIFY COLUMN reversal_flag VARCHAR(5);
SELECT COUNT(*) FROM upi_transaction_history;
DESCRIBE upi_transaction_history;
DELETE FROM upi_transaction_history;
SELECT COUNT(*) FROM merchant_info;
SELECT MIN(merchant_id), MAX(merchant_id)
FROM merchant_info;
ALTER TABLE upi_transaction_history
DROP FOREIGN KEY upi_transaction_history_ibfk_3;
SELECT COUNT(*) FROM upi_transaction_history;
SHOW CREATE TABLE upi_transaction_history;

ALTER TABLE upi_transaction_history
DROP FOREIGN KEY upi_transaction_history_ibfk_1;

ALTER TABLE upi_transaction_history
DROP FOREIGN KEY upi_transaction_history_ibfk_2;

ALTER TABLE upi_transaction_history
DROP FOREIGN KEY upi_transaction_history_ibfk_4;
DELETE FROM upi_transaction_history;
SELECT COUNT(*) FROM upi_transaction_history;
SHOW CREATE TABLE upi_transaction_history;
DESCRIBE upi_transaction_history;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'C:/Users/AAA/Desktop/Hands on  practice Project/Capstone Project/UPI Transactions Data Analysis/Datasets_-_UPI_Transactions_Data_Analysis/upi_transaction_history.csv'
INTO TABLE upi_transaction_history
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SHOW WARNINGS;
SELECT COUNT(*) FROM upi_transaction_history;
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT @@local_infile;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/upi_transaction_history.csv'
INTO TABLE upi_transaction_history
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM upi_transaction_history;
describe fraud_alert_history;
SELECT COUNT(*) FROM fraud_alert_history;
ALTER TABLE fraud_alert_history
MODIFY COLUMN resolved VARCHAR(10);
ALTER TABLE fraud_alert_history
MODIFY COLUMN resolution_date VARCHAR(20);
DELETE FROM fraud_alert_history;
ALTER TABLE fraud_alert_history
MODIFY COLUMN alert_date VARCHAR(20);
ALTER TABLE fraud_alert_history
MODIFY COLUMN resolution_date VARCHAR(20);
ALTER TABLE fraud_alert_history
MODIFY COLUMN alert_date TEXT;
ALTER TABLE fraud_alert_history
MODIFY COLUMN resolution_date TEXT;
SHOW CREATE TABLE fraud_alert_history;
DROP TABLE fraud_alert_history;
CREATE TABLE fraud_alert_history (alert_id VARCHAR(20) PRIMARY KEY, transaction_id VARCHAR(20), alert_type VARCHAR(50), alert_date VARCHAR(30),
    resolved VARCHAR(10), resolution_date VARCHAR(30), remarks TEXT);
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/fraud_alert_history.csv'
INTO TABLE fraud_alert_history
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
IGNORE 1 ROWS;
show warnings;
SELECT MIN(alert_id), MAX(alert_id)
FROM fraud_alert_history;
