-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH first_rec AS 
(SELECT 
  subject,
  quiz_date,
  score,
  ROW_NUMBER()OVER(PARTITION BY subject ORDER BY quiz_date ASC) rn  
FROM daily_quiz_scores
),
last_rec AS (
  SELECT 
    subject,
    quiz_date,
    score,
    ROW_NUMBER()OVER(PARTITION BY subject ORDER BY quiz_date DESC) rn   
FROM daily_quiz_scores
)
SELECT fr.subject,
        MAX(CASE WHEN fr.rn = 1 THEN fr.score END) AS first_score,
        MAX(CASE WHEN lr.rn = 1 THEN lr.score END) AS last_score
FROM first_rec fr  
JOIN last_rec lr 
ON fr.subject = lr.subject
WHERE fr.rn = 1 OR lr.rn = 1
GROUP BY fr.subject
