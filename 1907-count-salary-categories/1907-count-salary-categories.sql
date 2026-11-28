WITH categories AS (
    SELECT
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income BETWEEN 20000 AND 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END AS category,
        COUNT(*) AS category_count
    FROM Accounts
    GROUP BY category
),
all_categories AS (
    SELECT 'Low Salary' AS category
    UNION
    SELECT 'Average Salary'
    UNION
    SELECT 'High Salary'
)
SELECT
    ac.category,
    COALESCE(c.category_count, 0) AS accounts_count
FROM all_categories ac
LEFT JOIN categories c
    ON c.category = ac.category;