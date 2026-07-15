-- What is the average fuel price index?
SELECT ROUND(AVG(fuel_price_index), 2) AS avg_fuel_price_index
FROM Logistics_table;

-- Which shipments occurred when the fuel price index was above average?
SELECT shipment_id, fuel_price_index
FROM Logistics_table
WHERE fuel_price_index > (
	SELECT AVG(fuel_price_index)
	FROM Logistics_table
)
ORDER BY fuel_price_index DESC;

-- What is the average lead time at different fuel price ranges?
SELECT 
	CASE 
		WHEN fuel_price_index < 2 THEN '0-1'
		WHEN fuel_price_index < 3 THEN '1-2'
		WHEN fuel_price_index < 4 THEN '2-3'
		WHEN fuel_price_index < 5 THEN '3-4'
		ELSE '4+'		
	END AS fuel_price_range,
	ROUND(AVG(lead_time_days), 2) AS avg_lead_time_days
FROM Logistics_table
GROUP BY fuel_price_range
ORDER BY avg_lead_time_days DESC;


SELECT DISTINCT(fuel_price_index)
FROM Logistics_table
ORDER BY fuel_price_index