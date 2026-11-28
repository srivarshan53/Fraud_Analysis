# Databricks notebook source
# 1. Your existing table, as a DataFrame (like SELECT * FROM frauddata)
source = spark.table("`my-projects`.`fraud-analysis`.frauddata")

# 2. The "inbox" folder where daily files will arrive
landing = "/Volumes/my-projects/fraud-analysis/raw_files/landing"

# 3. A function that "delivers" one day's data as a CSV file
def land_day(day):
    (source
        .filter(f"CEIL(step / 24) = {day}")   # WHERE day = this day
        .coalesce(1)                           # put it in ONE file, not many
        .write
        .mode("overwrite")                     # replace if this day was written before
        .option("header", True)                # include column names in the CSV
        .csv(f"{landing}/day_{day:02d}"))      # save as landing/day_01, day_02, ...

# COMMAND ----------

land_day(4)

# COMMAND ----------

import time
from datetime import datetime

for d in range(9, 32):
    land_day(d)
    print(f"{datetime.now():%H:%M:%S}  delivered day {d:02d}")
    if d < 31:
        time.sleep(30)

# COMMAND ----------

