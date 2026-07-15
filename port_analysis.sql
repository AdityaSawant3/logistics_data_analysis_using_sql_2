-- 1. Which origin port has the highest number of shipments?
SELECT
	origin_port,
	COUNT(shipment_id) AS total_shipments
FROM logistics_table
GROUP BY origin_port
ORDER BY total_shipments DESC;

-- 2. Which destination port receives the most shipments?
SELECT
	destination_port,
	COUNT(shipment_id) AS total_shipments_received
FROM logistics_table
GROUP BY destination_port
ORDER BY total_shipments_received DESC;

-- 3. Which origin–destination route is used most frequently?
SELECT
	origin_port,
	destination_port,
	COUNT(*) AS total_shipments
FROM logistics_table
GROUP BY origin_port, destination_port
ORDER BY total_shipments DESC;

-- 4. Which route has the highest average lead time?
SELECT
	origin_port,
	destination_port,
	ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM logistics_table
GROUP BY origin_port, destination_port
ORDER BY avg_lead_time_days DESC;

-- 5. Which route experiences the most disruptions?
SELECT
	origin_port,
	destination_port,
	ROUND(
		SUM(disruption_occurred) * 100.0 / COUNT(*)
	, 2) AS disruption_percentage
FROM logistics_table
GROUP BY origin_port, destination_port
ORDER BY disruption_percentage DESC;

-- Observation: Rotterdam -> Marseile and Los Angeles -> Singapore are the most desruptional porst.