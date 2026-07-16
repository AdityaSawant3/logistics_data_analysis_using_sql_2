-- Which shipments have a geopolitical risk score above 8?
SELECT shipment_id, geopolitical_risk_score
FROM logistics_table
WHERE geopolitical_risk_score > 8
ORDER BY geopolitical_risk_score DESC;

-- Does higher geopolitical risk correspond to higher average lead times?
SELECT geopolitical_risk_score, ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM logistics_table
GROUP BY geopolitical_risk_score
ORDER BY avg_lead_time_days DESC;

SELECT CORR(geopolitical_risk_score, lead_time_days) AS corrlation
FROM logistics_table;
-- No relationship.
