-- What is the average carrier reliability score?
SELECT ROUND(AVG(carrier_reliability_score), 2) AS avg_carrier_reliability_score
FROM logistics_table;

-- Which shipments have the lowest carrier reliability scores?
SELECT 
	shipment_id,
	carrier_reliability_score
FROM logistics_table
ORDER BY carrier_reliability_score ASC;

-- Compare average lead times across carrier reliability score ranges.
SELECT 
	CASE 
		WHEN carrier_reliability_score <= 0.50 THEN '0-0.50'
		WHEN carrier_reliability_score <= 0.60 THEN '0.51-0.60'
		WHEN carrier_reliability_score <= 0.70 THEN '0.61-0.70'
		WHEN carrier_reliability_score <= 0.80 THEN '0.71-0.80'
		WHEN carrier_reliability_score <= 0.90 THEN '0.81-0.90'
		ELSE '0.91-1.00'
	END AS carrier_reliability_score_ranges,
	ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM logistics_table
GROUP BY carrier_reliability_score
ORDER BY carrier_reliability_score_ranges ASC;