import calendar

years = [1900, 2000, 2024, 2100]
for year in years:
    days = calendar.monthrange(year, 2)[1]
    print(f"February {year} has {days} days")

january_days = (calendar.monthrange(2024, 1)[1])
print(f"Number of days from January 1 to January 31 inclusive: {january_days}")
