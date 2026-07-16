-- How many shipments were disrupted?
SELECT
	COUNT(*) AS total_disrupted_shipments
FROM logistics_table
WHERE disruption_occurred = 1;

-- What percentage of shipments experienced disruptions?
SELECT
	CASE
		WHEN disruption_occurred = 1 THEN 'Yes'
		WHEN disruption_occurred = 0 THEN 'No'
	END AS disruption_occurred_categoty,
	ROUND(
		COUNT(*) * 100.0 / (SELECT COUNT(*) FROM logistics_table)
	, 2) AS disruption_percentage
FROM logistics_table
GROUP BY disruption_occurred
ORDER BY disruption_percentage DESC;

-- Which transport mode has the highest disruption count?
SELECT
	transport_mode,
	COUNT(*) AS total_disruptions
FROM logistics_table
WHERE disruption_occurred = 1
GROUP BY transport_mode
ORDER BY total_disruptions DESC;
-- or
SELECT
	transport_mode,
	SUM(CASE WHEN disruption_occurred = 1 THEN 1 ELSE 0 END) AS total_disruptions
FROM logistics_table
GROUP BY transport_mode
ORDER BY total_disruptions DESC;

-- Which product category experiences the most disruptions?
SELECT
	product_category,
	SUM(CASE WHEN disruption_occurred = 1 THEN 1 ELSE 0 END) AS total_disruptions
FROM logistics_table
GROUP BY product_category
ORDER BY total_disruptions DESC;

-- Which weather condition is associated with the most disruptions?
SELECT
	weather_condition,
	ROUND(
		SUM(CASE WHEN disruption_occurred = 1 THEN 1 ELSE 0 END) * 100.0 / (SELECT COUNT(*) FROM logistics_table)
	, 2) AS total_disruption_percentage
FROM logistics_table
WHERE disruption_occurred = 1
GROUP BY weather_condition
ORDER BY total_disruption_percentage DESC;

-- Which origin port has the highest disruption rate?
SELECT
	origin_port,
	ROUND(
		SUM(CASE WHEN disruption_occurred = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
	, 2) AS total_disruptions
FROM logistics_table
GROUP BY origin_port
ORDER BY total_disruptions DESC;