-- create summary table by day of week calculating total, average, and sum of rides
CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.summary_day_of_week` AS
SELECT
  day_name,
  day_of_week_num,
  member_casual,
  COUNT(*) AS total_rides,
  ROUND(AVG(ride_length_mins), 2) AS avg_ride_length_mins,
  ROUND(SUM(ride_length_mins), 2) AS sum_ride_length_mins
FROM 
  `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
GROUP BY 
  day_name,
  day_of_week_num,
  member_casual
ORDER BY 
  day_of_week_num,
  member_casual;