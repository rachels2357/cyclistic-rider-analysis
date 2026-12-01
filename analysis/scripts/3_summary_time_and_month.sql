CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.summary_time_and_month` AS
SELECT 
  member_casual,
  month_num,
  month_name,
  EXTRACT(HOUR FROM started_at) AS start_hour,
  CASE 
    WHEN EXTRACT(HOUR FROM started_at) BETWEEN 6 AND 9 THEN 'Morning rush hours (6am-9am)'
    WHEN EXTRACT(HOUR FROM started_at) BETWEEN 10 AND 15 THEN 'Midday hours (10am-3pm)'
    WHEN EXTRACT(HOUR FROM started_at) BETWEEN 16 AND 19 THEN 'Evening rush hours (4pm-7pm)'
    ELSE 'Night / Dawn'
  END AS time_of_day_bucket,
  COUNT(*) AS total_rides,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY member_casual), 1) AS pct_of_rider_type,
  ROUND(AVG(ride_length_mins), 2) AS avg_duration_mins,
  APPROX_QUANTILES(ride_length_mins, 2)[OFFSET(1)] AS median_duration_mins
FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
GROUP BY 
  month_num,
  month_name,
  member_casual,
  start_hour,
  time_of_day_bucket
ORDER BY 
  month_num,
  start_hour,
  member_casual;

/*  -- ride counts, percentage shares within each rider type, and ride durations for every month from January (1) to December (12)
SELECT 
  EXTRACT(MONTH FROM started_at) AS month_num,
  FORMAT_DATE('%B', DATE(started_at)) AS month_name,
  member_casual,
  COUNT(*) AS total_rides,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY member_casual), 1) AS pct_of_rider_type,
  ROUND(AVG(ride_length_mins), 2) AS avg_duration_mins,
  APPROX_QUANTILES(ride_length_mins, 2)[OFFSET(1)] AS median_duration_mins
FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
GROUP BY 
  month_num,
  month_name,
  member_casual
ORDER BY 
  month_num,
  member_casual;
  */