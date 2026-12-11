SELECT
    agencyName,
    COUNT(*) AS n,
    AVG(overrun) AS mean_overrun,
    AVG(CASE WHEN overrun > 0 THEN 100.0 ELSE 0 END) AS over_budget_pct
FROM analysis
GROUP BY agencyName
ORDER BY n DESC;

SELECT *
FROM analysis
WHERE overrun > 25
ORDER BY overrun DESC;