CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.summary_popular_stations` AS
-- Ranks popular start stations and review trends
SELECT 
  start_station_name,
  COUNT(*) AS total_starts,
  
  -- Rider types percent, recreational vs. commuter
  COUNTIF(member_casual = 'member') AS member_rides,
  COUNTIF(member_casual = 'casual') AS casual_rides,
  ROUND(COUNTIF(member_casual = 'casual') * 100.0 / COUNT(*), 1) AS pct_casual,
  
  -- Weekend riders percent, high = weekend recreational spot; low = weekday commuter transit hub
  ROUND(COUNTIF(LOWER(day_name) IN ('saturday', 'sunday')) * 100.0 / COUNT(*), 1) AS pct_weekend,
  
  -- Round-Trip percent, starting & ending at the same station = recreational
  ROUND(COUNTIF(start_station_name = end_station_name) * 100.0 / COUNT(*), 1) AS pct_round_trip,
  
  -- Average ride length, longer = leisure; shorter = point-to-point transit
  ROUND(AVG(ride_length_mins), 1) AS avg_length_mins,

  -- Tag station as recreational if causl rides > 50%
  CASE 
    WHEN COUNTIF(member_casual = 'casual') * 100.0 / COUNT(*) >= 50 THEN 'Recreational'
    ELSE 'Commuter Hub'
  END AS station_profile

FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
WHERE 
  start_station_name IS NOT NULL
  AND TRIM(start_station_name) != ''
GROUP BY 
  start_station_name
HAVING 
  COUNT(*) >= 100 -- Filters out temporary/test docks that have fewer than 100 so percentages stay meaningful
ORDER BY 
  total_starts DESC
LIMIT 25; -- top 25 businest stations 