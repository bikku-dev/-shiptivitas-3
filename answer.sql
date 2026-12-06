-- PART 1: Create a SQL query that maps out the daily active users before and after the feature change (2018-06-02)
SELECT
    date(login_timestamp, 'unixepoch') AS login_date,
    CASE
        WHEN date(login_timestamp, 'unixepoch') < '2018-06-02' THEN 'Before Release'
        ELSE 'After Release'
    END AS feature_period,
    COUNT(DISTINCT user_id) AS daily_active_users
FROM login_history
GROUP BY login_date
ORDER BY login_date;

-- Average Daily Active Users Before vs. After Feature Release
SELECT
    feature_period,
    ROUND(AVG(daily_active_users), 2) AS avg_daily_active_users
FROM (
    SELECT
        date(login_timestamp, 'unixepoch') AS login_date,
        CASE
            WHEN date(login_timestamp, 'unixepoch') < '2018-06-02' THEN 'Before Release'
            ELSE 'After Release'
        END AS feature_period,
        COUNT(DISTINCT user_id) AS daily_active_users
    FROM login_history
    GROUP BY login_date
)
GROUP BY feature_period;

-- PART 2: Create a SQL query that indicates the number of status changes by card (daily)
SELECT
    date(cch.timestamp, 'unixepoch') AS change_date,
    cch.cardID AS card_id,
    c.name AS card_name,
    COUNT(*) AS status_changes
FROM card_change_history cch
LEFT JOIN card c ON c.id = cch.cardID
WHERE cch.oldStatus IS NOT NULL
  AND cch.oldStatus != cch.newStatus
GROUP BY change_date, cch.cardID
ORDER BY change_date, cch.cardID;