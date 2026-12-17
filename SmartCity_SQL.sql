CREATE DATABASE SmartCity;
USE SmartCity;

CREATE TABLE SmartCityEnergy (
    MeterID VARCHAR(20),
    Zone VARCHAR(20),
    ConsumerType VARCHAR(20),
    Date DATE,
    EnergyConsumed_kWh DECIMAL(10,2),
    PeakUsage_kWh DECIMAL(10,2),
    OutageMinutes INT,
    MeterStatus VARCHAR(20),
    TariffRate DECIMAL(10,2)
);

SELECT * FROM smartcityenergy_500rows;

show tables;

-- Total and Average Daily Consumption by Zone

SELECT
    Zone,
    SUM(EnergyConsumed_kWh) AS Total_Consumption,
    AVG(EnergyConsumed_kWh) AS Avg_Consumption
FROM smartcityenergy_500rows
GROUP BY Zone;


-- Identify top 5 highest energy-consuming consumers by type

SELECT
	MeterID,
    ConsumerType,
    SUM(EnergyConsumed_kWh) AS Total_Consumption
FROM smartcityenergy_500rows    
GROUP BY MeterID, ConsumerType    
ORDER BY Total_Consumption DESC    
LIMIT 5;    
    
    
-- Monthly Trend of Consumption
SELECT
    MONTH(Date) AS MonthNo,
    Zone,
    SUM(EnergyConsumed_kWh) AS TotalConsumption
FROM smartcityenergy_500rows
GROUP BY MONTH(Date), Zone
ORDER BY MonthNo;
    
    
-- Average Cost Per Zone
    
SELECT
    Zone,
    AVG(EnergyConsumed_kWh * TariffRate) AS AvgCost
FROM smartcityenergy_500rows
GROUP BY Zone;
    

-- Highest Faults / Outages

-- Faulty Meter Count

SELECT
    MeterID,
    COUNT(*) AS FaultCount
FROM smartcityenergy_500rows
WHERE MeterStatus='Faulty'
GROUP BY MeterID
ORDER BY FaultCount DESC;

-- Highest Outage Minutes

SELECT
    MeterID,
    SUM(OutageMinutes) AS TotalOutage
FROM smartcityenergy_500rows
GROUP BY MeterID
ORDER BY TotalOutage DESC
LIMIT 10;
    

-- Lowest Energy Efficiency Zone

SELECT
    Zone,
    AVG(EnergyConsumed_kWh) AS AvgConsumption,
    AVG(OutageMinutes) AS AvgOutage
FROM smartcityenergy_500rows
GROUP BY Zone
ORDER BY AvgConsumption DESC, AvgOutage DESC;
    
    
-- Weekdays vs Weekend Peak Usage	

SELECT
CASE
    WHEN DAYOFWEEK(Date) IN (1,7)
    THEN 'Weekend'
    ELSE 'Weekday'
END AS DayType,
AVG(PeakUsage_kWh) AS AvgPeakUsage
FROM smartcityenergy_500rows
GROUP BY DayType;




