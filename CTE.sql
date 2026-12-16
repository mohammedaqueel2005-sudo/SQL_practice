-- Common Table Expression

-- WITH var_name AS (
--    ? SQL Query
--) 

-- subquery
SELECT 
    s.name AS "Studnet Name",
    s.branch AS "Student Branch",
    e.score
FROM exam_scores AS e
INNER JOIN students AS s ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score) FROM exam_scores
);

-- CTE FORM
WITH cls_avg AS (
    SELECT AVG(score) AS class_avg FROM exam_scores
)
SELECT 
    s.name AS "Studnet Name",
    s.branch AS "Student Branch",
    e.score,
FROM exam_scores AS e
INNER JOIN students AS s ON s.student_id = e.student_id
CROSS JOIN cls_avg
WHERE e.score > cls_avg.class_avg ;

-- criteria for placements
-- 1.atleast 1 exam attempt greater than 90
--AND 2. any 1 of there  projects should have marks greater than 85

-- subquery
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

-- cte

WITH exam_toppers AS (
    SELECT DISTINCT student_id FROM exam_scores
    WHERE score >= 90
),
project_toppers AS (
    SELECT student_id FROM projects
    WHERE marks >= 85
)
SELECT 
    s.student_id,
    s.name,
    s.branch
FROM students AS s
INNER JOIN exam_toppers AS et ON et.student_id = s.student_id
INNER JOIN project_toppers AS pt ON pt.student_id = S.student_id;
