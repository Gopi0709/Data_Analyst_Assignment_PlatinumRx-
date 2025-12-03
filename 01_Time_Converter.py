# 01_Time_Converter.py
# Converts minutes into "X hrs Y minutes"

def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    return f"{hours} hrs {minutes} minutes"

value = int(input())
print(convert_minutes(value))

