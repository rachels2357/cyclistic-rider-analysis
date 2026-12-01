-- combine the 12 tables to create new table, raw_yearlong_data
CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.raw_yearlong_data` AS 
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2025_10`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2025_11`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2025_12`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_01`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_02`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_03`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_04`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_05`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_06`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_07`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_08`
UNION ALL
SELECT * FROM `my-case-study-cyclistic-001.cycle_trip_data.2026_09`;