import requests
import pandas as pd
import pyodbc

# API setup
API_URL = "https://lbza.digitweb.co.za/api/getLiveData"
API_KEY = "88e73b8e-41ed-11f0-9b16-00259097df3f"

# SQL Server connection
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=NBK-GOMOLEMO-MO;"
    "DATABASE=Yarona_Vehicle_Data;"
    "UID=sa;"
    "PWD=password123"
)

# Step 1: Extract
response = requests.get(API_URL, params={"api_key": API_KEY})
data = response.json().get("vehicles", [])
df = pd.DataFrame(data)

# Step 2: Insert into SQL
conn = pyodbc.connect(conn_str)
cursor = conn.cursor()
insert_count = 0

for _, row in df.iterrows():
    cursor.execute("""
        INSERT INTO VehicleLiveData (
            vehicle_uid, imei, device_type, config, veh_grp, name, reg_num,
            last_response, gps_datetime, latitude, longitude, speed, heading,
            driver_id, supp_volt, int_batt_volt, int_temp, ext_temp,
            fuel_value, fuel_percent
        ) VALUES (
            ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
        )
    """, (
        row["vehicle_uid"], row["imei"], row["device_type"], row["config"],
        row["veh_grp"], row["name"], row["reg_num"], row["last_response"],
        row["gps_datetime"], row["latitude"], row["longitude"], row["speed"],
        row["heading"], row["driver_id"], row["supp_volt"], row["int_batt_volt"],
        row["int_temp"], row["ext_temp"], row["fuel_value"], row["fuel_percent"]
    ))
    insert_count += 1

conn.commit()
conn.close()

print(f"✅ {insert_count} records inserted into VehicleLiveData.")