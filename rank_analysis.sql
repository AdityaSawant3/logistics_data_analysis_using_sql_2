-- Rank shipments by lead time within each transport mode.
SELECT 
	transport_mode,
	lead_time_days,
	RANK() OVER (PARTITION BY transport_mode ORDER BY lead_time_days DESC) AS shipment_ranks
FROM logistics_table;

-- Find the shipment with the maximum lead time for each transport mode.
SELECT
	transport_mode,
	shipment_id,
	lead_time_days
FROM (
	SELECT
		transport_mode,
		shipment_id,
		lead_time_days,
		RANK() OVER(
			PARTITION BY transport_mode
			ORDER BY lead_time_days DESC
		) AS rnk
	FROM logistics_table
) rk_table
WHERE rnk = 1
ORDER BY lead_time_days DESC;

-- Calculate the running average of lead time by shipment date.
SELECT
	date,
	ROUND(AVG(lead_time_days) OVER(
		ORDER BY date
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
	), 2) AS running_avg
FROM logistics_table
ORDER BY date;

-- Rank ports by total shipment count.
SELECT
	origin_port,
	COUNT(*) AS total_shipments,
	RANK() OVER(ORDER BY COUNT(*) DESC) AS rnk
FROM logistics_table
GROUP BY origin_port
ORDER BY rnk DESC;

