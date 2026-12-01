-- create summary table representing rider overview
CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.summary_rider_highlights` AS
SELECT 
  member_casual,
  COUNT(*) AS total_rides,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS percent_of_total,
  ROUND(AVG(ride_length_mins), 2) AS avg_duration_mins,
  APPROX_QUANTILES(ride_length_mins, 2)[OFFSET(1)] AS median_duration_mins
FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
GROUP BY member_casual;