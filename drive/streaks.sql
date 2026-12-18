WITH distinct_logins AS (
    SELECT DISTINCT user_id, login_date
    FROM logins
),
numbered_logins AS (
    SELECT 
        user_id,
        login_date,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY login_date) AS r
    FROM distinct_logins
),
streak_groups AS (
    SELECT 
        user_id,
        login_date,
        julianday(login_date) - r AS grp
    FROM numbered_logins
)
SELECT user_id
FROM streak_groups
GROUP BY user_id, grp
HAVING COUNT(*) >= 3;
