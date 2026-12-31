-- 1. Tickets and average resolution time per category
SELECT category, COUNT(*) AS tickets, ROUND(AVG(hours_to_resolve),1) AS avg_hours
FROM tickets GROUP BY category ORDER BY tickets DESC;
-- 2. SLA compliance per priority
SELECT priority, ROUND(100.0*SUM(CASE WHEN hours_to_resolve<=sla_hours THEN 1 ELSE 0 END)/COUNT(*),1) AS sla_pct
FROM tickets GROUP BY priority;
-- 3. Monthly volume
SELECT substr(created,1,7) AS month, COUNT(*) AS tickets FROM tickets GROUP BY month ORDER BY month;
-- 4. Departments with more than 230 tickets
SELECT department, COUNT(*) AS tickets FROM tickets GROUP BY department HAVING COUNT(*)>230 ORDER BY tickets DESC;
