-- Which shipments have lead times above the overall average?
SELECT shipment_id, lead_time_days 
FROM logistics_table
WHERE lead_time_days > (SELECT ROUND(AVG(lead_time_days), 2) AS highest_lead_time FROM logistics_table)
ORDER BY lead_time_days DESC;

-- What are the top 10 shipments with the longest lead times?
SELECT shipment_id, lead_time_days 
FROM logistics_table
ORDER BY lead_time_days DESC
LIMIT 10;