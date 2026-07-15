-- Basic analysis.

-- 1. How many total shipments are there?
SELECT COUNT(*) FROM logistics_table

-- 2. How many unique origin ports and destination ports are there?
SELECT 
	COUNT(DISTINCT origin_port) AS total_origin_ports,
	COUNT(DISTINCT destination_port) AS total_destination_ports
FROM logistics_table;

-- 3. How many shipments are there for each transport mode?
SELECT
	transport_mode, COUNT(shipment_id) AS total_shipments
FROM logistics_table
GROUP BY transport_mode
ORDER BY total_shipments;

-- 4. How many shipments belong to each product category?
SELECT
	product_category,
	COUNT(shipment_id) AS total_shipments_per_products
FROM logistics_table
GROUP BY product_category
ORDER BY total_shipments_per_products DESC;
-- Observations: Electronics and textiles are the one mostly shipped.

-- 5. What is the average shipment weight?
SELECT ROUND(AVG(weight_mt), 2) AS avg_weight
FROM logistics_table;
-- The average shipment weight is 246.25 metric tons (MT).

-- 6. What is the average lead time?
SELECT ROUND(AVG(lead_time_days), 2) AS avg_lead_time_per_days
FROM logistics_table;