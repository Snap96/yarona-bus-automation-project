import requests
import pyodbc
import pandas as pd
import logging

# Setup logging
logging.basicConfig(
    filename="etl_log.txt",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

# API details
API_URL = "https://lbza.digitweb.co.za/api/getLiveData"
API_KEY = "88e73b8e-41ed-11f0-9b16-00259097df3f"

# SQL Server connection string
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=NBK-GOMOLEMO-MO;"
    "DATABASE=Yarona_Vehicle_Data;"
    "UID=sa;"
    "PWD=password123"
)

def extract():
    try:
        response = requests.get(API_URL, params={"api_key": API_KEY})
        response.raise_for_status()
        data = response.json()
        vehicles = data.get("vehicles", [])
        logging.info(f"✅ Extracted {len(vehicles)} vehicles from API.")
        return pd.DataFrame(vehicles)
    except Exception as e:
        logging.error(f"❌ API extraction failed: {e}")
        return pd.DataFrame()

def load(df):
    conn = pyodbc.connect(conn_str)
    cursor = conn.cursor()
    insert_count = 0

    for _, row in df.iterrows():
        try:
            cursor.execute("""
                INSERT INTO VehicleLiveData (
                    vehicle_uid, imei, device_type, config, veh_grp, name, reg_num,
                    last_response, gps_datetime, latitude, longitude, speed, heading,
                    driver_id, supp_volt, int_batt_volt, int_temp, ext_temp,
                    fuel_value, fuel_percent, ingestion_id, source, created_at
                ) VALUES (
                    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NEWID(), 'API', GETDATE()
                )
            """, (
                row["vehicle_uid"], row["gps_datetime"],
                row["vehicle_uid"], row["imei"], row["device_type"], row["config"],
                row["veh_grp"], row["name"], row["reg_num"], row["last_response"],
                row["gps_datetime"], row["latitude"], row["longitude"], row["speed"],
                row["heading"], row["driver_id"], row["supp_volt"], row["int_batt_volt"],
                row["int_temp"], row["ext_temp"], row["fuel_value"], row["fuel_percent"]
            ))
            insert_count += 1
        except Exception as e:
            logging.error(f"Insert failed for vehicle_uid {row.get('vehicle_uid')}: {e}")

    conn.commit()
    conn.close()
    print(f"✅ {insert_count} new records inserted into VehicleLiveData.")
    logging.info(f"Total records inserted: {insert_count}")

def run_etl():
    df = extract()
    if not df.empty:
        load(df)
    else:
        logging.warning("⚠️ No vehicle data to process.")

if __name__ == "__main__":
    run_etl()