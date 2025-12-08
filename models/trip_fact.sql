WITH trips AS (
    SELECT
        ride_id,
        DATE(TO_TIMESTAMP(started_at)) AS trip_date,
        start_station_id,
        end_station_id,
        member_casual,
        TIMESTAMPDIFF(
            second,
            TO_TIMESTAMP(started_at),
            TO_TIMESTAMP(ended_at)
        ) AS trip_duration_seconds
    FROM {{ ref('stage_bike') }}

    -- drop header row / any bad timestamps
    WHERE
        TRY_TO_TIMESTAMP(started_at) IS NOT NULL
        AND TRY_TO_TIMESTAMP(ended_at) IS NOT NULL
)

SELECT *
FROM trips
