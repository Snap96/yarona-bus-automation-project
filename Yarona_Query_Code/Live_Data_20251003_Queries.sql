CREATE TABLE VehicleLiveData (
    vehicle_uid VARCHAR(20),
    imei VARCHAR(20),
    device_type VARCHAR(50),
    config VARCHAR(50),
    veh_grp VARCHAR(50),
    name VARCHAR(50),
    reg_num VARCHAR(20),
    last_response DATETIME,
    gps_datetime DATETIME,
    latitude FLOAT,
    longitude FLOAT,
    speed INT,
    heading INT,
    driver_id VARCHAR(50),
    supp_volt FLOAT,
    int_batt_volt FLOAT,
    int_temp INT,
    ext_temp INT,
    fuel_value FLOAT,
    fuel_percent FLOAT
);

CREATE UNIQUE INDEX IX_VehicleLiveData_Unique
ON VehicleLiveData (vehicle_uid, gps_datetime);

ALTER TABLE VehicleLiveData
ADD ingestion_id UNIQUEIDENTIFIER DEFAULT NEWID(),
    source VARCHAR(100) DEFAULT 'API',
    created_at DATETIME DEFAULT GETDATE();

SELECT * FROM VehicleLiveData

ALTER TABLE VehicleLiveData ADD batch_id UNIQUEIDENTIFIER;

DROP INDEX IX_VehicleLiveData_Unique ON VehicleLiveData;

SELECT * 
FROM VehicleLiveData
ORDER BY name, gps_datetime ASC, last_response ASC

SELECT *
FROM VehicleLiveData
ORDER BY gps_datetime , last_response , name ;

SELECT *
FROM VehicleLiveData
ORDER BY gps_datetime ASC, last_response ASC, name ASC;

SELECT *
FROM VehicleLiveData
WHERE CAST(gps_datetime AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY gps_datetime ASC, name ASC;

SELECT *
FROM VehicleLiveData
WHERE CAST(gps_datetime AS DATE) = '2025-10-15'
ORDER BY name, gps_datetime ASC;
 