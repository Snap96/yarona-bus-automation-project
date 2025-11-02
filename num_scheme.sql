SELECT * FROM bus_data.`f16a nov_dw_25`;

-- Add the trip_id column
ALTER TABLE bus_data.`f16a nov_dw_25`
ADD trip_id VARCHAR(50);

-- Update the trip_id based on day of the week
UPDATE bus_data.`f16a nov_dw_25`
SET trip_id = 
    CASE 
        WHEN DATENAME(WEEKDAY, ['Service_Day']) IN ('Saturday') THEN 'RT-T-F6b-SAT-001'
        WHEN DATENAME(WEEKDAY, ['Service_Day']) IN ('Sunday') THEN 'RT-T-F6b-SUN-001'
        WHEN FORMAT([Service Day], 'yyyy-MM-dd') IN (
             -- Add more public holidays here
			'2024-12-16', '2024-12-25', '2024-12-26'
        ) THEN 'RT-T-F6b-PH-001'
        ELSE 'RT-T-F6b-W-001'
    END;