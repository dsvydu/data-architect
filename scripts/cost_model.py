"""Synthetic monthly cost estimator. Replace rates with contracted pricing."""
workloads = [
    {"name": "ingestion", "hours_per_day": 4, "units": 2, "rate_per_unit_hour": 1.50},
    {"name": "transform", "hours_per_day": 6, "units": 4, "rate_per_unit_hour": 2.00},
    {"name": "bi", "hours_per_day": 12, "units": 2, "rate_per_unit_hour": 2.50},
]
storage_tb = 5
storage_rate_per_tb_month = 25
total = storage_tb * storage_rate_per_tb_month
for w in workloads:
    monthly = w["hours_per_day"] * 30 * w["units"] * w["rate_per_unit_hour"]
    total += monthly
    print(w["name"], round(monthly, 2))
print("storage", storage_tb * storage_rate_per_tb_month)
print("estimated_monthly_total", round(total, 2))
print("Levers: auto-suspend, right-size, incremental loads, compaction, reserved capacity.")
