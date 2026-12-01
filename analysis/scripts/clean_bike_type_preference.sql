-- overall bike type totals and percentage to review preference

SELECT 
    rideable_type AS bike_type,

    -- count total rides per bike type
    COUNT(*) AS total_rides,

    -- calc each bike's percentage of the total bike rides rounded to 2 decimal places
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`), 2) AS percentage_of_rides
    -- ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage_of_rides -- x
    
FROM `my-case-study-cyclistic-001.cycle_trip_data.clean_yearlong_data`
GROUP BY rideable_type
ORDER BY total_rides DESC;