SELECT * FROM bus_data.`f4 dec_dw_25`;

-- Add the trip_id column
ALTER TABLE bus_data.`f4 dec_dw_25`
ADD trip_id VARCHAR(50);

UPDATE bus_data.`f4 dec_dw_25`
SET trip_id = 
    CASE 
        WHEN DAYNAME(Service_Day) = 'Saturday' THEN 'RT-T-F6b-SAT-001'
        WHEN DAYNAME(Service_Day) = 'Sunday' THEN 'RT-T-F6b-SUN-001'
        WHEN Service_Day IN ('2024-12-16', '2024-12-25', '2024-12-26') THEN 'RT-T-F6b-PH-001'
        ELSE 'RT-T-F6b-W-001'
    END;

