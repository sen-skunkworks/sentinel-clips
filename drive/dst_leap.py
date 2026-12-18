from datetime import datetime, timedelta, date
from zoneinfo import ZoneInfo

tz = ZoneInfo("America/New_York")
dt1 = datetime(2026, 11, 1, 0, 30, tzinfo=tz)
dt2 = dt1 + timedelta(hours=2)
print(f"1. {dt2.strftime('%Y-%m-%d %H:%M:%S %Z%z')}")

d1 = date(2024, 2, 29)
d2 = d1 + timedelta(days=366)
print(f"2. {d2}")

start = date(2024, 2, 28)
end = date(2025, 2, 28)
diff = (end - start).days
print(f"3. {diff}")
