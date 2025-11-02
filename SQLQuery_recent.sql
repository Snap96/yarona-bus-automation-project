SELECT *
FROM [Yarona_Vehicle_Data].[dbo].[VehicleLiveData]

SELECT *
FROM [Yarona_Vehicle_Data].[dbo].[VehicleLiveData]
WHERE CAST(gps_datetime AS DATE) = '2025-10-29'
ORDER BY name, gps_datetime ASC;
