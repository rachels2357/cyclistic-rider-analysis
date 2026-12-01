-- process raw_yearlong_data and create table clean_yearlong_data

CREATE OR REPLACE TABLE `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data` AS 

-- remove duplicate rows
SELECT DISTINCT ride_id, rideable_type, started_at, ended_at, 

-- calculate & create new column ride length in minutes
ROUND(TIMESTAMP_DIFF(ended_at, started_at, SECOND)/60, 2) AS ride_length_mins,

-- extract & create columns for day of week (1=Sun, 7=Sat) as number and name/label 
EXTRACT(DAYOFWEEK FROM started_at) AS day_of_week_num,
FORMAT_TIMESTAMP('%A', started_at) AS day_name,

-- extract & create columns for month (1=Jan, 12=Dec) as number and name/label 
EXTRACT(MONTH FROM started_at) AS month_num,
FORMAT_TIMESTAMP('%B', started_at) AS month_name,

start_station_name, end_station_name, member_casual

FROM `my-case-study-cyclistic-001.cycle_trip_data.raw_yearlong_data`
WHERE

-- filter out rides under 1 minute (60 seconds) and over 1 day (86400 seconds)
TIMESTAMP_DIFF(ended_at, started_at, SECOND)>=60
AND TIMESTAMP_DIFF(ended_at, started_at, SECOND)<=86400

-- filter out missing station names, ie, null values
AND start_station_name IS NOT NULL
AND end_station_name IS NOT NULL

-- filter out non test stations
AND UPPER(start_station_name) NOT LIKE '%TEST%'
AND UPPER(end_station_name) NOT LIKE '%TEST%';
