from datetime import datetime
from zoneinfo import ZoneInfo
from datetime import timedelta

tz = ZoneInfo("America/New_York")
start_time = datetime(2026, 3, 8, 1, 30, tzinfo=tz)
end_time = (start_time.astimezone(ZoneInfo("UTC")) + timedelta(hours=2)).astimezone(tz)
print(end_time.strftime("%Y-%m-%d %H:%M:%S %Z%z"))
