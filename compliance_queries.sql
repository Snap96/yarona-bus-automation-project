SELECT * FROM bus_data.trips_compliance_6_april_2025;

ALTER TABLE bus_data.trips_compliance_6_april_2025
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'CBD to Lentswe Str via Assegaai Str'
WHERE route = 'F13';

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'CBD to Lentswe Str via Assegaai Str'
WHERE route = 'F13';

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'CBD to Geelhoutpark SS (via Hediera/Assegaai/Sesame)'
WHERE route = 'F16a';

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'CBD to Geelhoutpark via Strumosa'
WHERE route = 'F14a';

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'CBD to Tlhabane West PS via Hedeira'
WHERE route = 'F15a';

UPDATE bus_data.trips_compliance_6_april_2025
SET direction = 'Foro Spar via Monareng str'
WHERE route = 'F6a';


SELECT Trip_id, TIMEDIFF(Scheduled_Departure_Time,Observed_Departure_Time) 
FROM bus_data.trips_compliance_6_april_2025
AS time_difference;

UPDATE bus_data.trips_compliance_6_april_2025
SET Time_Difference = TIMEDIFF(Scheduled_Departure_Time,Observed_Departure_Time);

UPDATE bus_data.trips_compliance_6_april_2025
SET time_difference = 
    CASE 
        WHEN Observed_Departure_Time = '00:00:00' THEN NULL
        ELSE TIMEDIFF(Scheduled_Departure_Time, Observed_Departure_Time)
    END;
    
/*UPDATE bus_data.trips_compliance_6_april_2025
SET Punctuality = 
    CASE 
        WHEN Time_Difference BETWEEN '-00:05:00' AND '00:05:00' THEN 'On time'
        WHEN Time_Difference >= '-00:10:00' THEN 'Early'
        WHEN Time_Difference >= '00:10:00' THEN 'Late'
        ELSE 'Non arrival'
    END; */

/*UPDATE bus_data.trips_compliance_6_april_2025
SET Punctuality = 
    CASE 
        WHEN Time_Difference BETWEEN '-00:05:00' AND '00:05:00' THEN 'On time'
        WHEN Time_Difference < '-00:05:00' THEN 'Early'
        WHEN Time_Difference > '00:05:00' THEN 'Late'
        ELSE 'Non arrival'
    END;*/

UPDATE bus_data.trips_compliance_6_april_2025
SET Punctuality = 
    CASE 
        WHEN Time_Difference BETWEEN '-00:05:00' AND '00:05:00' THEN 'On time'
        WHEN Time_Difference > '-00:05:00' THEN 'Early'
        WHEN Time_Difference < '00:05:00' THEN 'Late'
        ELSE 'Non arrival'
    END; /* WORKED*/

SELECT 
  Scheduled_Departure_Time,
  Observed_Departure_Time,
  TIMEDIFF(Observed_Departure_Time, Scheduled_Departure_Time) AS Time_Difference
FROM bus_data.trips_compliance_6_april_2025;

UPDATE bus_data.trips_compliance_6_april_2025
SET Punctuality = 
    CASE 
        WHEN Time_Difference BETWEEN '-00:05:00' AND '00:05:00' THEN 'On time'
        WHEN Time_Difference < '-00:05:00' THEN 'Early'
        WHEN Time_Difference > '00:05:00' THEN 'Late'
        ELSE 'Non arrival'
    END;

UPDATE bus_data.trips_compliance_6_april_2025
SET Punctuality = 
    CASE 
        WHEN Observed_Departure_Time = '00:00:00' THEN 'Non arrival'
        WHEN Time_Difference BETWEEN '-00:05:00' AND '00:05:00' THEN 'On time'
        WHEN Time_Difference < '-00:05:00' THEN 'Late'
        WHEN Time_Difference > '00:05:00' THEN 'Early'
        ELSE 'Non arrival'
    END; /* WORKED */
    
SELECT 
    SUM(punctuality = 'Early') AS Early_Count,
    SUM(punctuality = 'On time') AS OnTime_Count,
    SUM(punctuality = 'Late') AS Late_Count,
    SUM(punctuality = 'Non arrival') AS Non_arrival_Count
FROM bus_data.trips_compliance_6_april_2025;

SELECT 
    route,
    punctuality,
    COUNT(*) AS count
FROM bus_data.trips_compliance_6_april_2025
WHERE punctuality IN ('Early', 'On time', 'Late', 'Non arrival')
GROUP BY route, punctuality;

SELECT 
    route,
    SUM(punctuality = 'Early') AS Early_Count,
    SUM(punctuality = 'On time') AS OnTime_Count,
    SUM(punctuality = 'Late') AS Late_Count,
    SUM(punctuality = 'Non arrival') AS Non_arrival_Count
FROM bus_data.trips_compliance_6_april_2025
GROUP BY route;

SELECT Asset_code FROM bus_data.trips_compliance_6_april_2025
WHERE Asset_code NOT IN (SELECT Asset_Code FROM bus_data.vehicle_records);

INSERT INTO bus_data.vehicle_records (Asset_Code)
SELECT DISTINCT Asset_code FROM bus_data.trips_compliance_6_april_2025
WHERE Asset_code NOT IN (SELECT Asset_Code FROM bus_data.vehicle_records);

DESC bus_data.trips_compliance_6_april_2025;
DESC bus_data.vehicle_records;

SET FOREIGN_KEY_CHECKS = 1;