-- To import data first create the table.
CREATE TABLE Logistics_table (
	Shipment_ID	VARCHAR(20) PRIMARY KEY,
	Date DATE NOT NULL,
	Origin_Port	VARCHAR(30) NOT NULL,
	Destination_Port VARCHAR(30) NOT NULL,
	Transport_Mode VARCHAR(20) NOT NULL,
	Product_Category VARCHAR(20) NOT NULL,
	Distance_km	DECIMAL(10, 2) NOT NULL,
	Weight_MT DECIMAL(10, 2) NOT NULL,
	Fuel_Price_Index DECIMAL(10, 2) NOT NULL,
	Geopolitical_Risk_Score	DECIMAL(10, 2) NOT NULL,
	Weather_Condition VARCHAR(20) NOT NULL,
	Carrier_Reliability_Score DECIMAL(10, 2) NOT NULL,
	Lead_Time_Days DECIMAL(10, 2) NOT NULL,
	Disruption_Occurred INT NOT NULL
);

-- Verify it.
SELECT * FROM Logistics_table
LIMIT 10;