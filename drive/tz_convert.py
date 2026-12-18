from datetime import datetime
from zoneinfo import ZoneInfo

dt_str = "2026-01-15 09:00"
source_tz = ZoneInfo("Asia/Tokyo")
source_dt = datetime.strptime(dt_str, "%Y-%m-%d %H:%M").replace(tzinfo=source_tz)

target_cities = [
    "America/New_York",
    "Europe/London",
    "Australia/Sydney"
]

for city in target_cities:
    city_dt = source_dt.astimezone(ZoneInfo(city))
    date_str = city_dt.strftime("%Y-%m-%d")
    time_str = city_dt.strftime("%H:%M")
    offset_str = city_dt.strftime("%z")
    formatted_offset = f"{offset_str[:3]}:{offset_str[3:]}"
    print(f"{city}: {date_str} {time_str} (UTC {formatted_offset})")
