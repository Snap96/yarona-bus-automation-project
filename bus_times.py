import datetime
from datetime import date
import mysql.connector

cnx = mysql.connector.connect(
    user='root',
    password='your_password',
    host='localhost',
    port=3306,
    database='bus_data',
    auth_plugin='mysql_native_password'
)

mycursor = cnx.cursor()

#sql = "insert into bus_data.`11a_b nov_dw_25.xlsx` values ('Friday, 01 November 2024', '11b', 'CBD to Ramakoka  Str via Assegaai Str', '', '', '14:10:00')"
#mycursor.execute(sql)
#cnx.commit()
#x = datetime.datetime(2018, 5, 12)
#y = datetime.datetime(2018, 5, 20)

#print(x.strftime("%A %b %d %Y"))

#for x in range(6):
#  print(x) 

#for x in range(1, 30):
#  print(1, "November 2024") 

a = [
"05:00:00",
"05:15:00",
"05:30:00",
"05:45:00",
"06:00:00",
"06:15:00",
"06:30:00",
"06:45:00",
"07:00:00",
"07:15:00",
"07:30:00",
"07:45:00",
"08:00:00",
"08:30:00",
"09:00:00",
"09:30:00",
"10:00:00",
"10:30:00",
"11:00:00",
"11:30:00",
"12:00:00",
"12:30:00",
"13:00:00",
"13:30:00",
"14:00:00",
"14:30:00",
"15:00:00",
"15:15:00",
"15:30:00",
"15:45:00",
"16:00:00",
"16:15:00",
"16:30:00",
"16:45:00",
"17:00:00",
"17:15:00",
"17:30:00",
"17:45:00",
"18:00:00",
"18:15:00",
"18:45:00",
"19:15:00",
"19:45:00",
"20:15:00",
"20:45:00"

]

b = [
"06:00:00",
"06:15:00",
"06:30:00",
"06:45:00",
"07:00:00",
"07:15:00",
"07:30:00",
"07:45:00",
"08:00:00",
"08:15:00",
"08:30:00",
"08:45:00",
"09:00:00",
"09:15:00",
"09:30:00",
"09:45:00",
"10:00:00",
"10:15:00",
"10:45:00",
"11:15:00",
"11:45:00",
"12:15:00",
"12:45:00",
"13:15:00",
"13:45:00",
"14:15:00",
"14:45:00",
"15:15:00",
"15:45:00",
"16:15:00",
"16:45:00",
"17:15:00",
"17:45:00",
"18:15:00",
"18:45:00",
"19:15:00",
"19:45:00"
]

c = [
"06:00:00",
"06:15:00",
"06:30:00",
"06:45:00",
"07:00:00",
"07:15:00",
"07:30:00",
"07:45:00",
"08:00:00",
"08:15:00",
"08:30:00",
"08:45:00",
"09:00:00",
"09:15:00",
"09:30:00",
"09:45:00",
"10:00:00",
"10:15:00",
"10:45:00",
"11:15:00",
"11:45:00",
"12:15:00",
"12:45:00",
"13:15:00",
"13:45:00",
"14:15:00",
"14:45:00",
"15:15:00",
"15:45:00",
"16:15:00",
"16:45:00",
"17:15:00",
"17:45:00",
"18:15:00",
"18:45:00",
"19:15:00",
"19:45:00",

]

Day = "Friday, 28 February 2025"

Route = "F13"

Direction = "CBD to Lentswe Str via Assegaai Str"

#sql = "insert into bus_data.`11a_b nov_dw_25.xlsx` values ('Friday, 01 November 2024', '11b', $direction, '', '', '13:55:00')"
#mycursor.execute(sql)
#cnx.commit()

# On each iteration val
# represents the current item/element
for val in a:
    sqlValue = (Day, Route, Direction,"", "", val)
    sql = ("insert into bus_data.`f13 feb_dw_25` values (%s, %s, %s, %s, %s, %s)")
    mycursor.execute(sql, sqlValue)
    cnx.commit()
