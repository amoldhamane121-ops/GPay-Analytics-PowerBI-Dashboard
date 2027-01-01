CREATE DATABASE  gpay_portfolio;
USE gpay_portfolio;

SET @@cte_max_recursion_depth = 35000;
DROP TABLE IF EXISTS Insurance;
CREATE TABLE Insurance (
    Transaction_ID VARCHAR(20),
    User_ID VARCHAR(20),
    Date DATE,
    Insurance_Type VARCHAR(50),
    Premium DECIMAL(10, 2),
    Payment_Status VARCHAR(20),
    Reason VARCHAR(100)
);

INSERT INTO Insurance
WITH RECURSIVE nums AS (
    SELECT 1 AS n UNION ALL SELECT n + 1 FROM nums WHERE n < 20000
)
SELECT 
    CONCAT('INS', 100000 + n),
    CONCAT('USR', FLOOR(1 + RAND() * 10000)),
    DATE_ADD('2025-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
    ELT(FLOOR(1 + RAND() * 4), 'Bike', 'Car', 'Health Insurance', 'Life Insurance'),
    ROUND(500 + RAND() * 15000, 2),
    ELT(FLOOR(1 + RAND() * 6), 'Success', 'Success', 'Success', 'Success', 'Failed', 'Pending'),
    CASE WHEN RAND() < 0.25 THEN ELT(FLOOR(1 + RAND() * 3), 'Insufficient Balance', 'Bank Server Down', 'Timeout') ELSE 'Completed' END
FROM nums;

DROP TABLE IF EXISTS Loans;
CREATE TABLE Loans (
    Transaction_ID VARCHAR(20),
    User_ID VARCHAR(20),
    Date DATE,
    Loan_Type VARCHAR(50),
    Loan_Amount DECIMAL(12, 2),
    Payment_Status VARCHAR(20),
    Reason VARCHAR(100)
);

INSERT INTO Loans
WITH RECURSIVE nums AS (
    SELECT 1 AS n UNION ALL SELECT n + 1 FROM nums WHERE n < 20000
)
SELECT 
    CONCAT('LN', 100000 + n),
    CONCAT('USR', FLOOR(1 + RAND() * 10000)),
    DATE_ADD('2025-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
    ELT(FLOOR(1 + RAND() * 4), 'Personal Loan', 'Gold Loan', 'Home Loan', 'Education Loan'),
    ROUND(5000 + RAND() * 200000, 2),
    ELT(FLOOR(1 + RAND() * 6), 'Success', 'Success', 'Success', 'Success', 'Failed', 'Pending'),
    CASE WHEN RAND() < 0.25 THEN ELT(FLOOR(1 + RAND() * 3), 'Low Credit Score', 'KYC Pending', 'Bank Limit Exceeded') ELSE 'Completed' END
FROM nums;

DROP TABLE IF EXISTS Money_Transfer;
CREATE TABLE Money_Transfer (
    Transaction_ID VARCHAR(20),
    User_ID VARCHAR(20),
    Date DATE,
    Transfer_Type VARCHAR(50),
    Amount DECIMAL(10, 2),
    Payment_Status VARCHAR(20),
    Reason VARCHAR(100)
);

INSERT INTO Money_Transfer
WITH RECURSIVE nums AS (
    SELECT 1 AS n UNION ALL SELECT n + 1 FROM nums WHERE n < 30000
)
SELECT 
    CONCAT('MT', 100000 + n),
    CONCAT('USR', FLOOR(1 + RAND() * 10000)),
    DATE_ADD('2025-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
    ELT(FLOOR(1 + RAND() * 4), 'Bank Transfer', 'UPI ID', 'Phone Number', 'Self Transfer'),
    ROUND(10 + RAND() * 25000, 2),
    ELT(FLOOR(1 + RAND() * 6), 'Success', 'Success', 'Success', 'Success', 'Failed', 'Pending'),
    CASE WHEN RAND() < 0.25 THEN ELT(FLOOR(1 + RAND() * 3), 'Wrong UPI PIN', 'Daily Limit Exceeded', 'Network Error') ELSE 'Completed' END
FROM nums;

DROP TABLE IF EXISTS Recharge_Bills;
CREATE TABLE Recharge_Bills (
    Transaction_ID VARCHAR(20),
    User_ID VARCHAR(20),
    Date DATE,
    Recharge_Type VARCHAR(50),
    Amount DECIMAL(10, 2),
    Payment_Status VARCHAR(20),
    Reason VARCHAR(100)
);
INSERT INTO Recharge_Bills
WITH RECURSIVE nums AS (
    SELECT 1 AS n UNION ALL SELECT n + 1 FROM nums WHERE n < 30000
)
SELECT 
    CONCAT('RB', 100000 + n),
    CONCAT('USR', FLOOR(1 + RAND() * 10000)),
    DATE_ADD('2025-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
    ELT(FLOOR(1 + RAND() * 4), 'Mobile Phone', 'Electricity', 'Cable TV', 'FASTag'),
    ROUND(100 + RAND() * 5000, 2),
    ELT(FLOOR(1 + RAND() * 6), 'Success', 'Success', 'Success', 'Success', 'Failed', 'Pending'),
    CASE WHEN RAND() < 0.25 THEN ELT(FLOOR(1 + RAND() * 3), 'Operator Issue', 'Bill Already Paid', 'Server Timeout') ELSE 'Completed' END
FROM nums;

DROP TABLE IF EXISTS All_Transactions;
CREATE TABLE All_Transactions AS
SELECT Transaction_ID, User_ID, Date, Premium AS Amount, 'Insurance' AS Service, Insurance_Type AS 'Service Type', Payment_Status, Reason FROM Insurance
UNION ALL
SELECT Transaction_ID, User_ID, Date, Loan_Amount AS Amount, 'Loans' AS Service, Loan_Type AS 'Service Type', Payment_Status, Reason FROM Loans
UNION ALL
SELECT Transaction_ID, User_ID, Date, Amount, 'Money Transfer' AS Service, Transfer_Type AS 'Service Type', Payment_Status, Reason FROM Money_Transfer
UNION ALL
SELECT Transaction_ID, User_ID, Date, Amount, 'Recharge & Bills' AS Service, Recharge_Type AS 'Service Type', Payment_Status, Reason FROM Recharge_Bills;


DROP TABLE IF EXISTS All_Users;
CREATE TABLE All_Users AS
SELECT DISTINCT 
    User_ID,
    ELT(FLOOR(1 + RAND() * 6), 'Mumbai', 'Pune', 'Delhi', 'Bengaluru', 'Nashik', 'Nagpur') AS City,
    ELT(FLOOR(1 + RAND() * 4), '18-25', '26-35', '36-45', '46+') AS Age_Group,
    ELT(FLOOR(1 + RAND() * 2), 'Male', 'Female') AS Gender
FROM All_Transactions;

SELECT COUNT(*) AS Total_All_Transactions FROM All_Transactions;

USE gpay_portfolio;

SELECT * FROM All_Transactions LIMIT 10;
SELECT * FROM All_Users LIMIT 10;
SELECT * FROM Insurance LIMIT 10;
SELECT * FROM Loans LIMIT 10;
SELECT * FROM Money_Transfer LIMIT 10;
SELECT * FROM Recharge_Bills LIMIT 10;

USE gpay_portfolio;

-- 1. NULL (रिकाम्या) व्हॅल्यूज तपासा
SELECT 
    SUM(CASE WHEN Transaction_ID IS NULL THEN 1 ELSE 0 END) AS Null_Txn_ID,
    SUM(CASE WHEN User_ID IS NULL THEN 1 ELSE 0 END) AS Null_User_ID,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Null_Date,
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS Null_Amount,
    SUM(CASE WHEN Payment_Status IS NULL THEN 1 ELSE 0 END) AS Null_Status
FROM All_Transactions;

-- 1. NULL (रिकाम्या) व्हॅल्यूज तपासा
SELECT 
    SUM(CASE WHEN Transaction_ID IS NULL THEN 1 ELSE 0 END) AS Null_Txn_ID,
    SUM(CASE WHEN User_ID IS NULL THEN 1 ELSE 0 END) AS Null_User_ID,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Null_Date,
    SUM(CASE WHEN Amount IS NULL THEN 1 ELSE 0 END) AS Null_Amount,
    SUM(CASE WHEN Payment_Status IS NULL THEN 1 ELSE 0 END) AS Null_Status
FROM All_Transactions;
-- 2. डुप्लिकेट Transaction_ID आहेत का तपासा
SELECT Transaction_ID, COUNT(*) AS Cnt
FROM All_Transactions
GROUP BY Transaction_ID
HAVING Cnt > 1;

-- 3. निगेटिव्ह किंवा शून्य रकमा (Invalid Amounts) तपासा
SELECT COUNT(*) AS Invalid_Amounts
FROM All_Transactions
WHERE Amount <= 0;

-- 4. कॉलममध्ये अनावश्यक स्पेस आहेत का तपासा
SELECT COUNT(*) AS Extra_Spaces
FROM All_Transactions
WHERE Service != TRIM(Service) 
   OR Payment_Status != TRIM(Payment_Status);

USE gpay_portfolio;

-- 1. एकूण बिझनेस KPI (Overall Summary)
SELECT 
    COUNT(*) AS Total_Transactions,
    COUNT(DISTINCT User_ID) AS Total_Unique_Users,
    ROUND(SUM(Amount), 2) AS Total_Volume_INR,
    ROUND(AVG(Amount), 2) AS Avg_Transaction_Value
FROM All_Transactions;

-- 2. Payment Status प्रमाणे विश्लेषण (Success vs Failed vs Pending %)
SELECT 
    Payment_Status,
    COUNT(*) AS Transaction_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM All_Transactions), 2) AS Percentage,
    ROUND(SUM(Amount), 2) AS Total_Amount
FROM All_Transactions
GROUP BY Payment_Status
ORDER BY Transaction_Count DESC;

-- 3. कोणत्या Service मधून जास्त रक्कम आणि व्यवहार झाले?
SELECT 
    Service,
    COUNT(*) AS Total_Txns,
    ROUND(SUM(Amount), 2) AS Total_Amount,
    ROUND(SUM(CASE WHEN Payment_Status = 'Success' THEN Amount ELSE 0 END), 2) AS Successful_Amount
FROM All_Transactions
GROUP BY Service
ORDER BY Total_Amount DESC;

-- 4. कोणती Service Type (उदा. Gold Loan, UPI ID, Mobile Phone) जास्त चालली?
SELECT 
    Service,
    `Service Type`,
    COUNT(*) AS Total_Txns,
    ROUND(SUM(Amount), 2) AS Total_Amount
FROM All_Transactions
GROUP BY Service, `Service Type`
ORDER BY Total_Amount DESC
LIMIT 10;

-- 5. पेमेंट फेल (Failed) होण्याची मुख्य कारणे (Failure Reasons)
SELECT 
    Service,
    Reason,
    COUNT(*) AS Failed_Count
FROM All_Transactions
WHERE Payment_Status = 'Failed'
GROUP BY Service, Reason
ORDER BY Failed_Count DESC
LIMIT 10;

-- 6. शहरानुसार (City-wise) विश्लेषण (All_Users आणि All_Transactions जॉइन करून)
SELECT 
    u.City,
    COUNT(t.Transaction_ID) AS Total_Txns,
    ROUND(SUM(t.Amount), 2) AS Total_Amount
FROM All_Transactions t
INNER JOIN All_Users u ON t.User_ID = u.User_ID
GROUP BY u.City
ORDER BY Total_Amount DESC;

-- 7. महिन्यानुसार ट्रेंड (Monthly Trend - 2025 आणि 2026)
SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month_Year,
    COUNT(*) AS Total_Txns,
    ROUND(SUM(Amount), 2) AS Monthly_Volume
FROM All_Transactions
GROUP BY Month_Year
ORDER BY Month_Year;   