from datetime import datetime, timedelta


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

# Set the target year and month
year = 2024
month = 11  # March
start_date = datetime(year, month, 1)

# Loop through all the days of the month
for i in range(30):  # Maximum number of days in a month
    current_date = start_date + timedelta(days=i)
    for val in a:
        if current_date.month != month:  # Stop if we go beyond the target month
            break
        # Format as "Day, Date Month Year"
        formatted_date = current_date.strftime("%A, %d %B %Y")
        print(formatted_date, val)
