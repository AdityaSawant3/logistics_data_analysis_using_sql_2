-- Transport Mode Analysis

-- 1. Which transport mode has the highest average lead time?
SELECT 
	transport_mode,
	ROUND(AVG(lead_time_days), 2) AS highest_lead_time
FROM logistics_table
GROUP BY transport_mode
ORDER BY highest_lead_time DESC
LIMIT 1;

-- 2 Which transport mode carries the highest average shipment weight?
SELECT
	transport_mode,
	ROUND(AVG(weight_mt),2) AS avg_shipment_weight
FROM logistics_table
GROUP BY transport_mode
ORDER BY avg_shipment_weight DESC;

-- 3. Which transport mode covers the greatest average distance?
SELECT
	transport_mode,
	ROUND(AVG(distance_km),2) AS avg_shipment_distance_km
FROM logistics_table
GROUP BY transport_mode
ORDER BY avg_shipment_distance_km DESC;

-- 4. Which transport mode has the highest disruption rate?
SELECT
	 transport_mode,
	 ROUND(SUM(disruption_occurred) *  100.0 / COUNT(*), 2) AS disruption_percentage
FROM logistics_table
GROUP BY transport_mode
ORDER BY disruption_percentage DESC;

