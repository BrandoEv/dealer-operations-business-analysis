-- SQLite: run via python3 sql/run_analysis.py
SELECT COUNT(*) AS requests, ROUND(AVG(readiness_business_days),2) AS avg_readiness_days,
 ROUND(100.0*AVG(rework_flag),1) AS rework_pct,
 ROUND(100.0*AVG(CASE WHEN readiness_business_days <= 5 THEN 1.0 ELSE 0.0 END),1) AS within_5_days_pct
FROM transfers;

SELECT exception_reason, COUNT(*) AS requests,
 ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM transfers WHERE rework_flag=1),1) AS pct_of_rework
FROM transfers WHERE rework_flag=1 GROUP BY exception_reason ORDER BY requests DESC;

SELECT CASE WHEN rework_flag=1 THEN 'Returned for correction' ELSE 'First pass' END AS group_name,
 COUNT(*) AS requests, ROUND(AVG(readiness_business_days),2) AS average_days
FROM transfers GROUP BY rework_flag ORDER BY rework_flag;
