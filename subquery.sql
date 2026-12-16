CREATE TABLE students (
    student_id  SERIAL PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    branch      VARCHAR(30) NOT NULL
);

CREATE TABLE exam_scores (
    score_id    SERIAL PRIMARY KEY,
    student_id  INT NOT NULL REFERENCES students(student_id),
    subject     VARCHAR(30) NOT NULL,
    score       INT NOT NULL CHECK (score BETWEEN 0 AND 100),
    exam_month  VARCHAR(7) NOT NULL
);

CREATE TABLE projects (
    project_id  SERIAL PRIMARY KEY,
    student_id  INT NOT NULL REFERENCES students(student_id),
    title       VARCHAR(80) NOT NULL,
    marks       INT NOT NULL CHECK (marks BETWEEN 0 AND 100)
);

INSERT INTO students (name, branch) VALUES
('Rahul',  'CS'),
('Sneha',  'CS'),
('Amit',   'IT'),
('Priya',  'IT'),
('Rohan',  'CS'),   -- no exams
('Kavya',  'IT'),
('Arjun',  'CS'),
('Divya',  'IT');

INSERT INTO exam_scores (student_id, subject, score, exam_month) VALUES
(1, 'Math',    62, '2024-07'),
(1, 'SQL',     70, '2024-08'),
(1, 'Math',    72, '2024-09'),
(1, 'SQL',     88, '2024-09'),
(1, 'English', 65, '2024-10'),
(2, 'Math',    88, '2024-07'),
(2, 'SQL',     92, '2024-08'),
(2, 'Math',    91, '2024-09'),
(2, 'SQL',     95, '2024-09'),
(2, 'English', 78, '2024-10'),
(3, 'Math',    48, '2024-07'),
(3, 'SQL',     55, '2024-08'),
(3, 'Math',    55, '2024-09'),
(3, 'SQL',     60, '2024-09'),
(3, 'English', 70, '2024-10'),
(4, 'Math',    75, '2024-08'),
(4, 'SQL',     80, '2024-09'),
(4, 'SQL',     85, '2024-10'),
(4, 'English', 90, '2024-10'),
(6, 'Math',    70, '2024-09'),
(6, 'SQL',     78, '2024-10'),
(7, 'Math',    82, '2024-09'),
(7, 'SQL',     86, '2024-10'),
(8, 'Math',    68, '2024-09'),
(8, 'English', 72, '2024-10');

INSERT INTO projects (student_id, title, marks) VALUES
(1, 'Todo App in React',          78),
(2, 'E-commerce API',             96),
(3, 'Attendance Tracker',         72),
(4, 'Portfolio Website',          88),
(6, 'Blog CMS',                   81),
(7, 'Chat App with WebSockets',   90);

-- give scores which are greater than average score
SELECT 
    s.name AS "Studnet Name",
    s.branch AS "Student Branch",
    e.score
FROM exam_scores AS e
INNER JOIN students AS s ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score) FROM exam_scores
);

-- criteria for placements
-- 1.atleast 1 exam attempt greater than 90
--AND 2. any 1 of there  projects should have marks greater than 85

SELECT * FROM exam_scores
WHERE score >= 90;

SELECT * FROM projects
WHERE marks >= 85;

SELECT 
    s.student_id,
    s.name,
    s.branch
FROM students AS s
WHERE student_id IN (
    SELECT e.student_id
    FROM exam_scores AS e 
    LEFT JOIN projects p ON p.student_id = e.student_id
    WHERE score >= 90 AND marks >= 85
);

-- OR

SELECT 
    s.student_id,
    s.name,
    s.branch
FROM students AS s
WHERE s.student_id IN (
    SELECT student_id FROM exam_scores
    WHERE score >= 90
) AND
s.student_id IN (
    SELECT student_id FROM projects
    WHERE marks >= 85
);

-- we need to have total score student has earned and number of exams student has attempted
-- we also need to have student name and branch in the result

SELECT 
    student_id,
    SUM(score) AS "Total Score",
    COUNT(student_id) AS "No Of Attempts"
FROM exam_scores
GROUP BY student_id;

SELECT
    s.name,
    s.branch,
    total_stats.student_id,
    total_stats.total_score,
    total_stats.no_of_attempts
FROM (
    SELECT 
    student_id,
    SUM(score) AS total_score,
    COUNT(student_id) AS no_of_attempts
    FROM exam_scores
    GROUP BY student_id
) AS total_stats
INNER JOIN students AS s ON s.student_id = total_stats.student_id;

-- for each project get student's name, branch, project marks, and thier average eam Score on the same row

SELECT 
    student_id,
    AVG(score) AS avg_score
FROM exam_scores
GROUP BY student_id;

SELECT 
    total_stats.student_id,
    s.name,
    s.branch,
    p.title AS project_title,
    p.marks AS project_marks,
    total_stats.avg_exam_score
FROM projects AS p
LEFT JOIN students AS s ON s.student_id = p.student_id
LEFT JOIN (
    SELECT 
    student_id,
    AVG(score) AS avg_exam_score
    FROM exam_scores
    GROUP BY student_id
) AS total_stats ON total_stats.student_id = p.student_id;

-- there is a need of a report where we have list of exam attempts
-- which are above average
-- also include name of the student in the report

SELECT 
    student_id,
    subject,
    score
FROM exam_scores
WHERE score > (
    SELECT AVG(score) FROM exam_scores
);

SELECT
    total_stats.student_id,
    s.name,
    total_stats.subject,
    total_stats.score
FROM (
    SELECT 
    student_id,
    subject,
    score
    FROM exam_scores
    WHERE score > (
        SELECT AVG(score) FROM exam_scores
    )
) AS total_stats
LEFT JOIN students AS s ON s.student_id = total_stats.student_id;

-- OR

SELECT
    s.student_id,
    s.name,
    e.subject,
    e.score
FROM exam_scores AS e 
INNER JOIN students AS s ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score) FROM exam_scores
);

-----------

CREATE TABLE high_scorers_report (
    id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    student_name VARCHAR(50) NOT NULL,
    subject VARCHAR(30) NOT NULL,
    score INT NOT NULL,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO high_scorers_report (
    student_id,
    student_name,
    subject,
    score
) 
SELECT
    s.student_id,
    s.name,
    e.subject,
    e.score
FROM exam_scores AS e 
INNER JOIN students AS s ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score) FROM exam_scores
);

SELECT * FROM high_scorers_report;

-- Subqueries - Advantages:
-- • Concise and easy to write for simple problems
-- • Read naturally and are often intuitive to understand (Not in complex queries)
-- • Useful for filtering conditions or one time calculations, can be used in SELECT, INSERT, UPDATE and DELETE

-- Subqueries - Disadvantages:
-- • Deeply nested subqueries can become difficult to read and harder to debug
-- • Logic may need to be repeated if reused multiple times (CTEs are often preferred for better readability and reusability)
-- • Complex business logic is often easier to organize with CTEs