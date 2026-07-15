-- Which product category has the highest number of shipments?
SELECT product_category, COUNT(shipment_id) AS  total_shipments
FROM logistics_table
GROUP BY product_category
ORDER BY total_shipments DESC;


-- Which product category has the highest average lead time?
SELECT product_category, ROUND(AVG(lead_time_days), 2) AS  avg_lead_time
FROM logistics_table
GROUP BY product_category
ORDER BY avg_lead_time DESC;

-- Which product category has the highest disruption rate (PERCENTAGE)?
SELECT 
	product_category, 
	ROUND(SUM(disruption_occurred) * 100 / COUNT(*) , 2) AS  highest_disruption
FROM logistics_table
GROUP BY product_category
ORDER BY highest_disruption DESC;

-- What is the average shipment weight by product category?
SELECT 
	product_category, 
	ROUND(AVG(weight_mt), 2) AS  avg_shipment_weight_per_mt
FROM logistics_table
GROUP BY product_category
ORDER BY avg_shipment_weight_per_mt DESC;