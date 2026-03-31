-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH num_messages_sent AS( 
    SELECT user_name, 
      COUNT(message_id) AS tot_sent_messages,
      CAST(sent_at AS DATE) AS sent_date
    FROM npn_messages nm
    JOIN npn_users nu
    ON nm.sender_id = nu.user_id
GROUP BY user_name, CAST(sent_at AS DATE)
),

first_place AS (SELECT 
        sent_date,
        user_name,
        tot_sent_messages,
        RANK() OVER (PARTITION BY sent_date ORDER BY tot_sent_messages DESC) rk
FROM num_messages_sent)

SELECT sent_date, user_name, tot_sent_messages FROM first_place
WHERE rk = 1
