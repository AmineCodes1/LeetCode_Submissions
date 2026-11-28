# Write your MySQL query statement below
WITH heavy_weeks_employees AS 
(SELECT e.employee_id,e.employee_name,e.department,
YEARWEEK(m.meeting_date,3) AS meeting_week,
SUM(m.duration_hours) AS total_meeting_hours
FROM employees e
JOIN meetings m on e.employee_id=m.employee_id
GROUP BY e.employee_id,meeting_week
HAVING total_meeting_hours>20
)
SELECT employee_id,employee_name,department,COUNT(*) AS meeting_heavy_weeks
FROM heavy_weeks_employees
GROUP BY employee_id,employee_name
HAVING COUNT(*)>=2
ORDER BY meeting_heavy_weeks desc,employee_name;

