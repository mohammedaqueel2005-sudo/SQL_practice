SELECT * FROM exam_scores AS e;

SELECT 
    subject,
    SUM(score) AS subject_total
FROM exam_scores
GROUP BY subject;

-- window function
SELECT 
    *,
    SUM(score) OVER(PARTITION BY subject) AS subject_total
FROM exam_scores;

-- example :- bank passbook
-- intial balance = 0

-- 31st Dec  100 rupees 100
-- 1st  Jan  500 rupees 600
-- 11th Jan  500 rupees 1100
-- 15th Jan 1000 rupees 2100

-- this is called as Rolling total / Cumulative sum

CREATE TABLE bank_transactions (
    transaction_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    transaction_date DATE,
    transaction_type VARCHAR(20), -- deposit/withdraw
    amount DECIMAL(10,2)
);

INSERT INTO bank_transactions (
    transaction_id,
    account_holder,
    transaction_date,
    transaction_type,
    amount
)
VALUES
(1, 'Shubham', '2026-01-01', 'DEPOSIT',  1000),
(2, 'Shubham', '2026-01-03', 'WITHDRAW', -200),
(3, 'Shubham', '2026-01-05', 'DEPOSIT',   500),
(4, 'Shubham', '2026-01-07', 'WITHDRAW', -100),
(5, 'Rahul',   '2026-01-01', 'DEPOSIT',  2000),
(6, 'Rahul',   '2026-01-04', 'WITHDRAW', -300),
(7, 'Rahul',   '2026-01-06', 'DEPOSIT',   400);

SELECT * FROM bank_transactions;

SELECT
    *,
    SUM(amount) OVER(PARTITION BY account_holder ORDER BY transaction_date) AS Closing_balance
FROM bank_transactions;

-- Ranking window function

-- Row_number(), Rank(), Dense_Rank()

INSERT INTO exam_scores
(student_id, subject, score, exam_month) VALUES
(7, 'English', 94,  '2024-11'),
(7, 'History', 95,  '2024-11'),
(5, 'Math',    50,  '2024-09'),
(5, 'SQL',     50,  '2024-10'),
(5, 'English', 100, '2024-10');

SELECT * FROM students;

SELECT * FROM exam_scores;

SELECT 
    e.student_id,
    s.name,
    s.branch,
    SUM(e.score) AS total_score,
    ROW_NUMBER() OVER(PARTITION BY s.branch ORDER BY SUM(score) DESC),
    RANK() OVER(PARTITION BY s.branch ORDER BY SUM(score) DESC) AS Rank_num,
    Dense_RANK() OVER(PARTITION BY s.branch ORDER BY SUM(score) DESC) AS Dense_rank_no
FROM exam_scores AS e
INNER JOIN students AS s ON s.student_id = e.student_id 
GROUP BY e.student_id, s.name, s.branch;