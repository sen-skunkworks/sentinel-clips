from datetime import datetime, timezone
from zoneinfo import ZoneInfo
from datetime import timedelta

tz = ZoneInfo("America/New_York")
dt = datetime(2026, 11, 1, 0, 30, tzinfo=tz)
result = (dt.astimezone(timezone.utc) + timedelta(hours=2)).astimezone(tz)
print(result)
