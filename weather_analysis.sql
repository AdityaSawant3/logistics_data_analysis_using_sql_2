-- Which weather condition has the most shipments?
SELECT
	weather_condition,
	COUNT(*) AS total_shipments
FROM logistics_table
GROUP BY weather_condition
ORDER BY total_shipments DESC

-- Which weather condition has the highest disruption rate (Percentage)?
SELECT
	weather_condition,
	SUM(disruption_occurred) * 100 / COUNT(*) AS total_delay_percentage
FROM logistics_table
GROUP BY weather_condition
ORDER BY total_delay_percentage DESC
-- Observations: 80-100% delay happens due to Hurricane & Stormy weather.

-- What is the average lead time under each weather condition?
SELECT
	weather_condition,
	ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM logistics_table
GROUP BY weather_condition
ORDER BY avg_lead_time_days DESC