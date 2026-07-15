-- What is the average distance by transport mode?
SELECT 
	transport_mode,
	ROUND(AVG(distance_km), 2) AS avg_distance_km
FROM logistics_table
GROUP BY transport_mode
ORDER BY avg_distance_km DESC;

-- Which shipments traveled more than 1000 km?
SELECT 
	shipment_id,
	distance_km
FROM logistics_table
WHERE distance_km > 1000
ORDER BY distance_km DESC;

-- What is the average weight for each transport mode?
SELECT 
	transport_mode,
	ROUND(AVG(weight_mt), 2) AS avg_weight_mt
FROM logistics_table
GROUP BY transport_mode
ORDER BY avg_weight_mt DESC;

-- Which shipments have above-average weights?
SELECT shipment_id, weight_mt AS weight_mt
FROM logistics_table
WHERE weight_mt > (
	SELECT AVG(weight_mt)
	FROM logistics_table
)
ORDER BY weight_mt DESC