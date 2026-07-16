-- Top 5 origin ports by shipment volume.
SELECT
	origin_port,
	COUNT(*) AS volume
FROM logistics_table
GROUP BY origin_port
ORDER BY volume DESC
LIMIT 5;

-- Top 5 destination ports by shipment volume.
SELECT
	destination_port,
	COUNT(*) AS volume
FROM logistics_table
GROUP BY destination_port
ORDER BY volume DESC
LIMIT 5;

-- Top 10 longest-distance shipments.
SELECT
	shipment_id,
	distance_km
FROM logistics_table
ORDER BY distance_km DESC
LIMIT 10;
15
-- Top 10 heaviest shipments.
SELECT
	shipment_id,
	weight_mt
FROM logistics_table
ORDER BY weight_mt DESC
LIMIT 10;

-- Top 5 routes with the highest average lead time.
SELECT
	origin_port, destination_port, ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM logistics_table
GROUP BY origin_port, destination_port
ORDER BY avg_lead_time_days DESC
LIMIT 5;